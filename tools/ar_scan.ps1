param([string]$Base = "http://127.0.0.1:5781", [string]$OutDir)
# Read-only scan of the AssetRipper session: finds SkillDefs and CharacterBody components, saves records as JSON.
Add-Type -AssemblyName System.Net.Http
$hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
function Get-Text($path, $json) { $u = "$Base$path" + "?Path=" + [uri]::EscapeDataString($json); return $hc.GetStringAsync($u).Result }
function Get-Links($html, $kind) { [regex]::Matches($html, 'href="/' + $kind + '/View\?Path=([^"]+)"[^>]*>([^<]*)<') | ForEach-Object { [pscustomobject]@{ Path = [uri]::UnescapeDataString([Net.WebUtility]::HtmlDecode($_.Groups[1].Value)); Text = $_.Groups[2].Value } } }

$root = Get-Text "/Bundles/View" '{"P":[]}'
$bundles = Get-Links $root "Bundles" | Where-Object { $_.Text -match '^ror2-' }
$skills = @(); $bodies = @(); $sprites = @{}
foreach ($b in $bundles) {
  $bh = Get-Text "/Bundles/View" $b.Path
  $cols = Get-Links $bh "Collections"
  foreach ($c in $cols) {
    $ch = Get-Text "/Collections/View" $c.Path
    $rows = [regex]::Matches($ch, '(?s)<tr[^>]*>(.*?)</tr>') | ForEach-Object {
      $r = [Net.WebUtility]::HtmlDecode([uri]::UnescapeDataString($_.Groups[1].Value)); $d = [regex]::Match($r, '"D":(-?\d+)').Groups[1].Value
      $cells = @([regex]::Matches($r, '(?s)<t[dh][^>]*>(.*?)</t[dh]>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', '').Trim() })
      if ($d -and $cells.Count -ge 3) { [pscustomobject]@{ D = $d; Class = $cells[$cells.Count-2]; Name = $cells[$cells.Count-1] } }
    }
    foreach ($r in $rows) {
      $ap = '{"C":' + $c.Path + ',"D":' + $r.D + '}'
      if ($r.Class -eq 'Sprite') { $sprites[$r.D] = [pscustomobject]@{ Bundle = $b.Text; Path = $ap; Name = $r.Name } ; continue }
      if ($r.Class -ne 'MonoBehaviour') { continue }
      try { $y = Get-Text "/Assets/Yaml" $ap } catch { continue }
      if ($y -match 'skillNameToken:') {
        $g = { param($k) $m = [regex]::Match($y, "(?m)^\s*$k\s*:\s*(.*)$"); if ($m.Success) { $m.Groups[1].Value.Trim() } }
        $skills += [pscustomobject]@{ Bundle = $b.Text; Asset = (& $g 'm_Name'); Token = (& $g 'skillNameToken'); DescToken = (& $g 'skillDescriptionToken');
          Icon = [regex]::Match($y, 'icon: \{m_FileID: (-?\d+), m_PathID: (-?\d+)').Groups[2].Value; Cooldown = (& $g 'baseRechargeInterval'); Stock = (& $g 'baseMaxStock'); Path = $ap }
      } elseif ($y -match 'baseMaxHealth:' -and $y -match 'baseNameToken:') {
        $g = { param($k) $m = [regex]::Match($y, "(?m)^\s*$k\s*:\s*(.*)$"); if ($m.Success) { $m.Groups[1].Value.Trim() } }
        $bodies += [pscustomobject]@{ Bundle = $b.Text; NameToken = (& $g 'baseNameToken'); Health = (& $g 'baseMaxHealth'); Regen = (& $g 'baseRegen'); Damage = (& $g 'baseDamage');
          Armor = (& $g 'baseArmor'); Speed = (& $g 'baseMoveSpeed'); LvlHealth = (& $g 'levelMaxHealth'); LvlDamage = (& $g 'levelDamage'); Crit = (& $g 'baseCrit');
          Portrait = [regex]::Match($y, 'portraitIcon: \{m_FileID: (-?\d+), m_PathID: (-?\d+)').Groups[2].Value; Path = $ap }
      }
    }
  }
  Write-Output ("{0}: skills {1}, bodies {2}, sprites {3}" -f $b.Text.Substring(0, [Math]::Min(40, $b.Text.Length)), $skills.Count, $bodies.Count, $sprites.Count)
}
$skills | ConvertTo-Json -Depth 4 | Out-File "$OutDir\ar_skills.json" -Encoding utf8
$bodies | ConvertTo-Json -Depth 4 | Out-File "$OutDir\ar_bodies.json" -Encoding utf8
$sprites.GetEnumerator() | ForEach-Object { [pscustomobject]@{ D = $_.Key; Bundle = $_.Value.Bundle; Path = $_.Value.Path; Name = $_.Value.Name } } | ConvertTo-Json -Depth 4 | Out-File "$OutDir\ar_sprites.json" -Encoding utf8
"done"
