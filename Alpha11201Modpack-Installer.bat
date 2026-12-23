@echo off
setlocal
chcp 65001 >nul
set "SELF=%~f0"
set "PS1=%TEMP%\alpha11201_installer.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Sta -Command "$raw=[IO.File]::ReadAllText($env:SELF,[Text.Encoding]::UTF8); $a=$raw.LastIndexOf('#__PS_BEGIN__'); $b=$raw.LastIndexOf('#__PS_END__'); if($a -lt 0 -or $b -lt 0){exit 2}; $code=$raw.Substring($a+13,$b-$a-13); [IO.File]::WriteAllText($env:PS1,$code,(New-Object System.Text.UTF8Encoding -ArgumentList $false))"
if errorlevel 1 (
  echo Failed to start installer.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Sta -File "%PS1%"
set "RC=%ERRORLEVEL%"
del "%PS1%" >nul 2>&1
exit /b %RC%

#__PS_BEGIN__
$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
try { [Console]::InputEncoding = [Text.Encoding]::UTF8 } catch {}
try { $Host.UI.RawUI.WindowTitle = 'Alpha 1.1.2_01 Modpack Installer' } catch {}
try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch {}
try { Add-Type -AssemblyName System.Windows.Forms } catch {}
$script:Lang = 'en'
$T = @{
  'corner_warn' = @{ en = 'V0FSTklORyEgVEhJUyBNVVNUIEJFIEEgMS4yMC4xIEZPUkdFIElOU1RBTkNFIQ=='; pl = 'VVdBR0EhIFRPIE1VU0kgQlnEhiBJTlNUQU5DSkEgRk9SR0UgMS4yMC4xIQ=='; ru = '0JLQndCY0JzQkNCd0JjQlSEg0K3QotCeINCU0J7Qm9CW0J3QkCDQkdCr0KLQrCDQmNCd0KHQotCQ0J3QptCY0K8gRk9SR0UgMS4yMC4xIQ==' }
  'header_title' = @{ en = 'QWxwaGEgMS4xLjJfMDEgTW9kcGFjayBJbnN0YWxsZXI='; pl = 'SW5zdGFsYXRvciBtb2RwYWNrYSBBbHBoYSAxLjEuMl8wMQ=='; ru = '0KPRgdGC0LDQvdC+0LLRidC40Log0LzQvtC00L/QsNC60LAgQWxwaGEgMS4xLjJfMDE=' }
  'lang_title' = @{ en = 'U2VsZWN0IGluc3RhbGxhdGlvbiBsYW5ndWFnZTo='; pl = 'V3liaWVyeiBqxJl6eWsgaW5zdGFsYWNqaTo='; ru = '0JLRi9Cx0LXRgNC40YLQtSDRj9C30YvQuiDRg9GB0YLQsNC90L7QstC60Lg6' }
  'lang_en' = @{ en = 'MSkgRW5nbGlzaA=='; pl = 'MSkgRW5nbGlzaA=='; ru = 'MSkgRW5nbGlzaA==' }
  'lang_pl' = @{ en = 'MikgUG9sc2tp'; pl = 'MikgUG9sc2tp'; ru = 'MikgUG9sc2tp' }
  'lang_ru' = @{ en = 'Mykg0KDRg9GB0YHQutC40Lk='; pl = 'Mykg0KDRg9GB0YHQutC40Lk='; ru = 'Mykg0KDRg9GB0YHQutC40Lk=' }
  'lang_en_name' = @{ en = 'RW5nbGlzaA=='; pl = 'RW5nbGlzaA=='; ru = 'RW5nbGlzaA==' }
  'lang_pl_name' = @{ en = 'UG9sc2tp'; pl = 'UG9sc2tp'; ru = 'UG9sc2tp' }
  'lang_ru_name' = @{ en = '0KDRg9GB0YHQutC40Lk='; pl = '0KDRg9GB0YHQutC40Lk='; ru = '0KDRg9GB0YHQutC40Lk=' }
  'choose' = @{ en = 'WW91ciBjaG9pY2U='; pl = 'VHfDs2ogd3liw7Ny'; ru = '0JLQsNGIINCy0YvQsdC+0YA=' }
  'invalid' = @{ en = 'SW52YWxpZCBjaG9pY2UuIFRyeSBhZ2Fpbi4='; pl = 'TmllcHJhd2lkxYJvd3kgd3liw7NyLiBTcHLDs2J1aiBwb25vd25pZS4='; ru = '0J3QtdCy0LXRgNC90YvQuSDQstGL0LHQvtGALiDQn9C+0L/RgNC+0LHRg9C50YLQtSDRgdC90L7QstCwLg==' }
  'launcher_title' = @{ en = 'U2VsZWN0IHlvdXIgbGF1bmNoZXI6'; pl = 'V3liaWVyeiBzd8OzaiBsYXVuY2hlcjo='; ru = '0JLRi9Cx0LXRgNC40YLQtSDQstCw0Ygg0LvQsNGD0L3Rh9C10YA6' }
  'lname_1' = @{ en = 'TWluZWNyYWZ0IExhdW5jaGVyIChvZmZpY2lhbCBsYXVuY2hlcik='; pl = 'TWluZWNyYWZ0IExhdW5jaGVyIChvZmljamFsbnkgbGF1bmNoZXIp'; ru = 'TWluZWNyYWZ0IExhdW5jaGVyICjQvtGE0LjRhtC40LDQu9GM0L3Ri9C5INC70LDRg9C90YfQtdGAKQ==' }
  'lname_2' = @{ en = 'VExhdW5jaGVy'; pl = 'VExhdW5jaGVy'; ru = 'VExhdW5jaGVy' }
  'lname_3' = @{ en = 'R0RMYXVuY2hlcg=='; pl = 'R0RMYXVuY2hlcg=='; ru = 'R0RMYXVuY2hlcg==' }
  'lname_4' = @{ en = 'U0tMYXVuY2hlcg=='; pl = 'U0tMYXVuY2hlcg=='; ru = 'U0tMYXVuY2hlcg==' }
  'lname_5' = @{ en = 'UHJpc21MYXVuY2hlcg=='; pl = 'UHJpc21MYXVuY2hlcg=='; ru = 'UHJpc21MYXVuY2hlcg==' }
  'instance_title' = @{ en = 'RW50ZXIgdGhlIGZ1bGwgcGF0aCB0byB0aGUgaW5zdGFuY2UgZm9sZGVyOg=='; pl = 'UG9kYWogcGXFgm7EhSDFm2NpZcW8a8SZIGRvIGZvbGRlcnUgaW5zdGFuY2ppOg=='; ru = '0JLQstC10LTQuNGC0LUg0L/QvtC70L3Ri9C5INC/0YPRgtGMINC6INC/0LDQv9C60LUg0LjQvdGB0YLQsNC90YHQsDo=' }
  'instance_hint' = @{ en = 'KFlvdSBjYW4gZHJhZyBhbmQgZHJvcCB0aGUgZm9sZGVyIGhlcmUuIEV4YW1wbGU6'; pl = 'KE1vxbxlc3ogcHJ6ZWNpxIVnbsSFxIcgaSB1cHXFm2NpxIcgZm9sZGVyIHR1dGFqLiBQcnp5a8WCYWQ6'; ru = 'KNCS0Ysg0LzQvtC20LXRgtC1INC/0LXRgNC10YLQsNGJ0LjRgtGMINC/0LDQv9C60YMg0YHRjtC00LAuINCf0YDQuNC80LXRgDo=' }
  'path_invalid' = @{ en = 'VGhlIHBhdGggZG9lcyBub3QgZXhpc3Qgb3IgaXMgbm90IGEgZm9sZGVyLiBUcnkgYWdhaW4u'; pl = 'xZpjaWXFvGthIG5pZSBpc3RuaWVqZSBsdWIgbmllIGplc3QgZm9sZGVyZW0uIFNwcsOzYnVqIHBvbm93bmllLg=='; ru = '0J/Rg9GC0Ywg0L3QtSDRgdGD0YnQtdGB0YLQstGD0LXRgiDQuNC70Lgg0L3QtSDRj9Cy0LvRj9C10YLRgdGPINC/0LDQv9C60L7QuS4g0J/QvtC/0YDQvtCx0YPQudGC0LUg0YHQvdC+0LLQsC4=' }
  'instance_prompt' = @{ en = 'SW5zdGFuY2UgcGF0aA=='; pl = 'xZpjaWXFvGthIGluc3RhbmNqaQ=='; ru = '0J/Rg9GC0Ywg0Log0LjQvdGB0YLQsNC90YHRgw==' }
  'info_title' = @{ en = 'SW5mb3JtYXRpb24='; pl = 'SW5mb3JtYWNqYQ=='; ru = '0JjQvdGE0L7RgNC80LDRhtC40Y8=' }
  'info_text' = @{ en = 'SW5mb3JtYXRpb24gbm90ZQoKVGhlIG1vZHBhY2sgd2lsbCBhZmZlY3QgdGhlIG1vZHMsIGNvbmZpZ3MsIHNldHRpbmdzIGFuZCBvdGhlciBmaWxlcyBpbnNpZGUgeW91ciBjaG9zZW4gaW5zdGFuY2UuCkJhY2t1cCBjb3BpZXMgb2YgZXZlcnl0aGluZyB0aGF0IHdpbGwgYmUgYWZmZWN0ZWQgd2lsbCBiZSBjcmVhdGVkIGJlZm9yZSBpbnN0YWxsYXRpb24uCgpXQVJOSU5HOiBDbG9zaW5nIG9yIGludGVycnVwdGluZyB0aGUgaW5zdGFsbGVyIHdoaWxlIGl0IGlzIHJ1bm5pbmcgY2FuIGNhdXNlIHRoZSBmaWxlcyB0byBiZWNvbWUgY29ycnVwdGVkLgoKWW91IHdpbGwgaGF2ZSBhIDEwIHNlY29uZCBjb3VudGRvd24gYmVmb3JlIHlvdSBjYW4gY29udGludWUu'; pl = 'Tm90YXRrYSBpbmZvcm1hY3lqbmEKCk1vZHBhY2sgem1vZHlmaWt1amUgbW9keSwga29uZmlndXJhY2plLCB1c3Rhd2llbmlhIGkgaW5uZSBwbGlraSB3IHd5YnJhbmVqIGluc3RhbmNqaS4KUHJ6ZWQgaW5zdGFsYWNqxIUgem9zdGFuxIUgdXR3b3J6b25lIGtvcGllIHphcGFzb3dlIHdzenlzdGtpZWdvLCBjbyB6b3N0YW5pZSB6bWllbmlvbmUuCgpPU1RSWkXFu0VOSUU6IFphbWtuacSZY2llIGx1YiBwcnplcndhbmllIGluc3RhbGF0b3JhIHcgdHJha2NpZSBkemlhxYJhbmlhIG1vxbxlIHNwb3dvZG93YcSHIHVzemtvZHplbmllIHBsaWvDs3cuCgpQcnplZCBrb250eW51b3dhbmllbSByb3pwb2N6bmllIHNpxJkgMTAtc2VrdW5kb3dlIG9kbGljemFuaWUu'; ru = '0JjQvdGE0L7RgNC80LDRhtC40L7QvdC90LDRjyDQt9Cw0LzQtdGC0LrQsAoK0JzQvtC00L/QsNC6INC40LfQvNC10L3QuNGCINC80L7QtNGLLCDQutC+0L3RhNC40LPRg9GA0LDRhtC40LgsINC90LDRgdGC0YDQvtC50LrQuCDQuCDQtNGA0YPQs9C40LUg0YTQsNC50LvRiyDQsiDQstGL0LHRgNCw0L3QvdC+0Lwg0LjQvdGB0YLQsNC90YHQtS4K0J/QtdGA0LXQtCDRg9GB0YLQsNC90L7QstC60L7QuSDQsdGD0LTRg9GCINGB0L7Qt9C00LDQvdGLINGA0LXQt9C10YDQstC90YvQtSDQutC+0L/QuNC4INCy0YHQtdCz0L4sINGH0YLQviDQsdGD0LTQtdGCINC30LDRgtGA0L7QvdGD0YLQvi4KCtCS0J3QmNCc0JDQndCY0JU6INCX0LDQutGA0YvRgtC40LUg0LjQu9C4INC/0YDQtdGA0YvQstCw0L3QuNC1INGD0YHRgtCw0L3QvtCy0YnQuNC60LAg0LLQviDQstGA0LXQvNGPINGA0LDQsdC+0YLRiyDQvNC+0LbQtdGCINC/0YDQuNCy0LXRgdGC0Lgg0Log0L/QvtCy0YDQtdC20LTQtdC90LjRjiDRhNCw0LnQu9C+0LIuCgrQn9C10YDQtdC0INC/0YDQvtC00L7Qu9C20LXQvdC40LXQvCDQvdCw0YfQvdGR0YLRgdGPIDEwLdGB0LXQutGD0L3QtNC90YvQuSDQvtCx0YDQsNGC0L3Ri9C5INC+0YLRgdGH0ZHRgi4=' }
  'countdown' = @{ en = 'Q291bnRkb3duOg=='; pl = 'T2RsaWN6YW5pZTo='; ru = '0J7QsdGA0LDRgtC90YvQuSDQvtGC0YHRh9GR0YI6' }
  'agree_prompt' = @{ en = 'VHlwZSBleGFjdGx5ICJJIGFncmVlIGFuZCB1bmRlcnN0YW5kIHRoZSBkYW5nZXJzIiB0byBjb250aW51ZQ=='; pl = 'V3Bpc3ogZG9rxYJhZG5pZSAiSSBhZ3JlZSBhbmQgdW5kZXJzdGFuZCB0aGUgZGFuZ2VycyIsIGFieSBrb250eW51b3dhxIc='; ru = '0JLQstC10LTQuNGC0LUg0YLQvtGH0L3QviAiSSBhZ3JlZSBhbmQgdW5kZXJzdGFuZCB0aGUgZGFuZ2VycyIsINGH0YLQvtCx0Ysg0L/RgNC+0LTQvtC70LbQuNGC0Yw=' }
  'agree_wrong' = @{ en = 'VGhlIHBocmFzZSB3YXMgbm90IGVudGVyZWQgY29ycmVjdGx5LiBUcnkgYWdhaW4u'; pl = 'RnJhemEgem9zdGHFgmEgd3Bpc2FuYSBuaWVwcmF3aWTFgm93by4gU3Byw7NidWogcG9ub3duaWUu'; ru = '0KTRgNCw0LfQsCDQstCy0LXQtNC10L3QsCDQvdC10LLQtdGA0L3Qvi4g0J/QvtC/0YDQvtCx0YPQudGC0LUg0YHQvdC+0LLQsC4=' }
  'press_install' = @{ en = 'UHJlc3MgYW55IGtleSB0byBJbnN0YWxs'; pl = 'TmFjacWbbmlqIGRvd29sbnkga2xhd2lzeiwgYWJ5IHphaW5zdGFsb3dhxIc='; ru = '0J3QsNC20LzQuNGC0LUg0LvRjtCx0YPRjiDQutC70LDQstC40YjRgyDQtNC70Y8g0YPRgdGC0LDQvdC+0LLQutC4' }
  'fetch_manifest' = @{ en = 'RG93bmxvYWRpbmcgbWFuaWZlc3QuLi4='; pl = 'UG9iaWVyYW5pZSBtYW5pZmVzdHUuLi4='; ru = '0JfQsNCz0YDRg9C30LrQsCDQvNCw0L3QuNGE0LXRgdGC0LAuLi4=' }
  'downloading_label' = @{ en = 'Q3VycmVudGx5IGRvd25sb2FkaW5n'; pl = 'QWt0dWFsbmllIHBvYmllcmFueSBwbGlr'; ru = '0KHQtdC50YfQsNGBINC30LDQs9GA0YPQttCw0LXRgtGB0Y8=' }
  'backup_start' = @{ en = 'QmFja2luZyB1cCBleGlzdGluZyBmaWxlcy4uLg=='; pl = 'VHdvcnplbmllIGtvcGlpIHphcGFzb3dlaiBpc3RuaWVqxIVjeWNoIHBsaWvDs3cuLi4='; ru = '0KDQtdC30LXRgNCy0L3QvtC1INC60L7Qv9C40YDQvtCy0LDQvdC40LUg0YHRg9GJ0LXRgdGC0LLRg9GO0YnQuNGFINGE0LDQudC70L7Qsi4uLg==' }
  'backup_done' = @{ en = 'QmFja3VwIGNyZWF0ZWQ6IA=='; pl = 'VXR3b3J6b25vIGtvcGnEmSB6YXBhc293xIU6IA=='; ru = '0KDQtdC30LXRgNCy0L3QsNGPINC60L7Qv9C40Y8g0YHQvtC30LTQsNC90LA6IA==' }
  'applying' = @{ en = 'SW5zdGFsbGluZyBmaWxlcy4uLg=='; pl = 'SW5zdGFsb3dhbmllIHBsaWvDs3cuLi4='; ru = '0KPRgdGC0LDQvdC+0LLQutCwINGE0LDQudC70L7Qsi4uLg==' }
  'install_done' = @{ en = 'SW5zdGFsbGF0aW9uIGNvbXBsZXRlISBCYWNrdXAgc2F2ZWQgYXQ6'; pl = 'SW5zdGFsYWNqYSB6YWtvxYRjem9uYSEgS29waWEgemFwYXNvd2EgemFwaXNhbmEgdzo='; ru = '0KPRgdGC0LDQvdC+0LLQutCwINC30LDQstC10YDRiNC10L3QsCEg0KDQtdC30LXRgNCy0L3QsNGPINC60L7Qv9C40Y8g0YHQvtGF0YDQsNC90LXQvdCwINCyOg==' }
  'press_exit' = @{ en = 'UHJlc3MgYW55IGtleSB0byBleGl0'; pl = 'TmFjacWbbmlqIGRvd29sbnkga2xhd2lzeiwgYWJ5IHd5asWbxIc='; ru = '0J3QsNC20LzQuNGC0LUg0LvRjtCx0YPRjiDQutC70LDQstC40YjRgyDQtNC70Y8g0LLRi9GF0L7QtNCw' }
  'remembered_title' = @{ en = 'UHJldmlvdXMgaW5zdGFsbGF0aW9uIGRldGVjdGVk'; pl = 'V3lrcnl0byBwb3ByemVkbmnEhSBpbnN0YWxhY2rEmQ=='; ru = '0J7QsdC90LDRgNGD0LbQtdC90LAg0L/RgNC10LTRi9C00YPRidCw0Y8g0YPRgdGC0LDQvdC+0LLQutCw' }
  'remembered_lang' = @{ en = 'TGFuZ3VhZ2U6IA=='; pl = 'SsSZenlrOiA='; ru = '0K/Qt9GL0Lo6IA==' }
  'remembered_launcher' = @{ en = 'TGF1bmNoZXI6IA=='; pl = 'TGF1bmNoZXI6IA=='; ru = '0JvQsNGD0L3Rh9C10YA6IA==' }
  'remembered_instance' = @{ en = 'SW5zdGFuY2U6IA=='; pl = 'SW5zdGFuY2phOiA='; ru = '0JjQvdGB0YLQsNC90YE6IA==' }
  'press_uninstall' = @{ en = 'UHJlc3MgYW55IGtleSB0byBVbmluc3RhbGw='; pl = 'TmFjacWbbmlqIGRvd29sbnkga2xhd2lzeiwgYWJ5IG9kaW5zdGFsb3dhxIc='; ru = '0J3QsNC20LzQuNGC0LUg0LvRjtCx0YPRjiDQutC70LDQstC40YjRgyDQtNC70Y8g0YPQtNCw0LvQtdC90LjRjw==' }
  'uninstall_start' = @{ en = 'UmVtb3ZpbmcgaW5zdGFsbGVkIGZpbGVzIGFuZCByZXN0b3JpbmcgYmFja3VwLi4u'; pl = 'VXN1d2FuaWUgemFpbnN0YWxvd2FueWNoIHBsaWvDs3cgaSBwcnp5d3JhY2FuaWUga29waWkgemFwYXNvd2VqLi4u'; ru = '0KPQtNCw0LvQtdC90LjQtSDRg9GB0YLQsNC90L7QstC70LXQvdC90YvRhSDRhNCw0LnQu9C+0LIg0Lgg0LLQvtGB0YHRgtCw0L3QvtCy0LvQtdC90LjQtSDRgNC10LfQtdGA0LLQvdC+0Lkg0LrQvtC/0LjQuC4uLg==' }
  'uninstall_done' = @{ en = 'VW5pbnN0YWxsIGNvbXBsZXRlISBPcmlnaW5hbCBmaWxlcyBoYXZlIGJlZW4gcmVzdG9yZWQu'; pl = 'T2RpbnN0YWxvd2FuaWUgemFrb8WEY3pvbmUhIE9yeWdpbmFsbmUgcGxpa2kgem9zdGHFgnkgcHJ6eXdyw7Njb25lLg=='; ru = '0KPQtNCw0LvQtdC90LjQtSDQt9Cw0LLQtdGA0YjQtdC90L4hINCY0YHRhdC+0LTQvdGL0LUg0YTQsNC50LvRiyDQstC+0YHRgdGC0LDQvdC+0LLQu9C10L3Riy4=' }
  'error_title' = @{ en = 'SW5zdGFsbGVyIGVycm9y'; pl = 'QsWCxIVkIGluc3RhbGF0b3Jh'; ru = '0J7RiNC40LHQutCwINGD0YHRgtCw0L3QvtCy0YnQuNC60LA=' }
  'error_download' = @{ en = 'RmFpbGVkIHRvIGRvd25sb2FkOiA='; pl = 'TmllIHVkYcWCbyBzacSZIHBvYnJhxIc6IA=='; ru = '0J3QtSDRg9C00LDQu9C+0YHRjCDQt9Cw0LPRgNGD0LfQuNGC0Yw6IA==' }
  'error_manifest' = @{ en = 'RmFpbGVkIHRvIGRvd25sb2FkIG9yIHJlYWQgdGhlIG1hbmlmZXN0Lg=='; pl = 'TmllIHVkYcWCbyBzacSZIHBvYnJhxIcgbHViIG9kY3p5dGHEhyBtYW5pZmVzdHUu'; ru = '0J3QtSDRg9C00LDQu9C+0YHRjCDQt9Cw0LPRgNGD0LfQuNGC0Ywg0LjQu9C4INC/0YDQvtGH0LjRgtCw0YLRjCDQvNCw0L3QuNGE0LXRgdGCLg==' }
  'error_size' = @{ en = 'RmlsZSBzaXplIHZlcmlmaWNhdGlvbiBmYWlsZWQ6IA=='; pl = 'V2VyeWZpa2FjamEgcm96bWlhcnUgcGxpa3UgbmllIHBvd2lvZMWCYSBzacSZOiA='; ru = '0J/RgNC+0LLQtdGA0LrQsCDRgNCw0LfQvNC10YDQsCDRhNCw0LnQu9CwINC90LUg0YPQtNCw0LvQsNGB0Yw6IA==' }
  'error_hash' = @{ en = 'RmlsZSB2ZXJpZmljYXRpb24gZmFpbGVkIChoYXNoIG1pc21hdGNoKTog'; pl = 'V2VyeWZpa2FjamEgcGxpa3UgbmllIHBvd2lvZMWCYSBzacSZIChuaWV6Z29kbnkgc2tyw7N0KTog'; ru = '0J/RgNC+0LLQtdGA0LrQsCDRhNCw0LnQu9CwINC90LUg0YPQtNCw0LvQsNGB0YwgKNC90LXRgdC+0LLQv9Cw0LTQtdC90LjQtSDRhdC10YjQsCk6IA==' }
  'uninstall_missing_backup' = @{ en = 'QmFja3VwIGZvbGRlciBpcyBtaXNzaW5nLCBzbyB0aGUgb3JpZ2luYWwgZmlsZXMgY2Fubm90IGJlIHJlc3RvcmVkLg=='; pl = 'QnJha3VqZSBmb2xkZXJ1IGtvcGlpIHphcGFzb3dlaiwgd2nEmWMgbmllIG1vxbxuYSBwcnp5d3LDs2NpxIcgb3J5Z2luYWxueWNoIHBsaWvDs3cu'; ru = '0J/QsNC/0LrQsCDRgNC10LfQtdGA0LLQvdC+0Lkg0LrQvtC/0LjQuCDQvtGC0YHRg9GC0YHRgtCy0YPQtdGCLCDQv9C+0Y3RgtC+0LzRgyDQuNGB0YXQvtC00L3Ri9C1INGE0LDQudC70Ysg0L3QtdCy0L7Qt9C80L7QttC90L4g0LLQvtGB0YHRgtCw0L3QvtCy0LjRgtGMLg==' }
}

function L([string]$key) {
  $entry = $T[$key]
  if ($null -eq $entry) { return $key }
  $b64 = $entry[$script:Lang]
  if (-not $b64) { $b64 = $entry['en'] }
  return [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($b64))
}

function Decode-B64Url([string]$s) {
  $t = $s.Replace('-', '+').Replace('_', '/')
  $mod = $t.Length % 4
  if ($mod -eq 2) { $t += '==' } elseif ($mod -eq 3) { $t += '=' }
  return [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($t))
}

function Initialize-Screen {
  try { Clear-Host } catch {}
  $bw = 60
  Write-Host ('=' * $bw) -ForegroundColor DarkCyan
  Write-Host ('  ' + (L 'header_title')) -ForegroundColor Cyan
  Write-Host ('=' * $bw) -ForegroundColor DarkCyan
  $w1 = '!!! 1.20.1 FORGE INSTANCE REQUIRED !!!'
  $w2 = L 'corner_warn'
  $inner = [Math]::Max($w1.Length, $w2.Length) + 2
  $top = '+' + ('-' * $inner) + '+'
  $l1 = '|' + (' ' + $w1).PadRight($inner) + '|'
  $l2 = '|' + (' ' + $w2).PadRight($inner) + '|'
  $boxWidth = $top.Length
  $winW = 120
  try { $winW = [Console]::WindowWidth } catch {}
  if ($winW -ge ($bw + $boxWidth + 2)) {
    try {
      $x = $winW - $boxWidth - 1
      [Console]::SetCursorPosition($x, 0)
      Write-Host $top -ForegroundColor Red
      [Console]::SetCursorPosition($x, 1)
      Write-Host $l1 -ForegroundColor Red
      [Console]::SetCursorPosition($x, 2)
      Write-Host $l2 -ForegroundColor Yellow
      [Console]::SetCursorPosition($x, 3)
      Write-Host $top -ForegroundColor Red
      [Console]::SetCursorPosition(0, 4)
    } catch {
      try { [Console]::SetCursorPosition(0, 4) } catch {}
    }
  } else {
    try { [Console]::SetCursorPosition(0, 3) } catch {}
    Write-Host $w1 -ForegroundColor Red
    Write-Host $w2 -ForegroundColor Yellow
  }
  Write-Host ''
}

$script:Repo = 'xXLo0tinGGXx/alpha-11201-modpack'
$script:Branch = 'main'
$script:StateDir = Join-Path $env:APPDATA 'Alpha11201Installer'
$script:StateFile = Join-Path $script:StateDir 'state.json'
$script:Instance = ''
$script:Launcher = 0
$script:TotalBytes = [long]0
$script:DoneBytes = [long]0
$script:ProgressRow = -1
$script:ProgressName = ''
$script:LastUiTicks = [long]0
$script:Buf = New-Object byte[] 262144

function Read-State {
  if (-not (Test-Path -LiteralPath $script:StateFile)) { return $null }
  try {
    $raw = [IO.File]::ReadAllText($script:StateFile, [Text.Encoding]::UTF8)
    return ($raw | ConvertFrom-Json)
  } catch {
    return $null
  }
}

function Write-State($obj) {
  if (-not (Test-Path -LiteralPath $script:StateDir)) {
    New-Item -ItemType Directory -Force -Path $script:StateDir | Out-Null
  }
  $json = $obj | ConvertTo-Json -Depth 6
  $utf8NoBom = New-Object System.Text.UTF8Encoding -ArgumentList $false
  [IO.File]::WriteAllText($script:StateFile, $json, $utf8NoBom)
}

function Array-Prop($obj, [string]$name) {
  if ($null -eq $obj) { return @() }
  $prop = $obj.PSObject.Properties[$name]
  if ($null -eq $prop -or $null -eq $prop.Value) { return @() }
  return @($prop.Value)
}

function Lang-Name([string]$code) {
  if ($code -eq 'pl') { return (L 'lang_pl_name') }
  if ($code -eq 'ru') { return (L 'lang_ru_name') }
  return (L 'lang_en_name')
}

function Draw-Progress {
  if ($script:ProgressRow -lt 0) { return }
  $width = 118
  try { $width = [Math]::Max(40, [Console]::WindowWidth - 1) } catch {}
  $total = [double]$script:TotalBytes
  $pct = 0
  if ($total -gt 0.0) {
    $pct = [int][Math]::Floor(([double]$script:DoneBytes / $total) * 100.0)
  }
  if ($pct -lt 0) { $pct = 0 }
  if ($pct -gt 100) { $pct = 100 }
  $barW = [Math]::Min(40, [Math]::Max(10, $width - 30))
  $filled = [int][Math]::Floor($barW * $pct / 100.0)
  $bar = ('#' * $filled) + ('-' * ($barW - $filled))
  $doneMb = ([double]$script:DoneBytes / 1MB).ToString('0.0', [Globalization.CultureInfo]::InvariantCulture)
  $totMb = ($total / 1MB).ToString('0.0', [Globalization.CultureInfo]::InvariantCulture)
  $line0 = '  [' + $bar + '] ' + $pct.ToString().PadLeft(3) + '%  ' + $doneMb + ' / ' + $totMb + ' MB'
  $line1 = '  ' + (L 'downloading_label') + ':'
  $name = [string]$script:ProgressName
  if (-not $name) { $name = '' }
  $max = [Math]::Max(10, $width - 2)
  $segments = @()
  while ($name.Length -gt 0 -and $segments.Count -lt 4) {
    $take = [Math]::Min($max, $name.Length)
    $segments += $name.Substring(0, $take)
    if ($take -ge $name.Length) { $name = '' } else { $name = $name.Substring($take) }
  }
  while ($segments.Count -lt 4) { $segments += ' ' }
  $all = @($line0, $line1) + $segments
  try {
    for ($i = 0; $i -lt 6; $i++) {
      $txt = [string]$all[$i]
      if ($txt.Length -gt ($width - 1)) { $txt = $txt.Substring(0, $width - 1) }
      $txt = $txt.PadRight($width)
      [Console]::SetCursorPosition(0, $script:ProgressRow + $i)
      [Console]::Write($txt)
    }
    [Console]::SetCursorPosition(0, [Math]::Min($script:ProgressRow + 6, [Console]::BufferHeight - 1))
  } catch {}
}

function Get-UrlText([string]$url) {
  $req = [Net.HttpWebRequest]::Create($url)
  $req.UserAgent = 'Alpha11201ModpackInstaller/1.0'
  $req.Timeout = 30000
  $req.ReadWriteTimeout = 60000
  $req.AllowAutoRedirect = $true
  $resp = $req.GetResponse()
  try {
    $stream = $resp.GetResponseStream()
    $reader = New-Object IO.StreamReader($stream, [Text.Encoding]::UTF8)
    try { return $reader.ReadToEnd() } finally { $reader.Close() }
  } finally {
    $resp.Close()
  }
}

function Download-Part([string]$part, [string]$dest) {
  $urls = @(
    ("https://raw.githubusercontent.com/" + $script:Repo + "/" + $script:Branch + "/files/" + $part),
    ("https://github.com/" + $script:Repo + "/raw/" + $script:Branch + "/files/" + $part)
  )
  $startDone = $script:DoneBytes
  $lastMsg = ''
  for ($attempt = 0; $attempt -lt 3; $attempt++) {
    foreach ($url in $urls) {
      $script:DoneBytes = $startDone
      $script:ProgressName = $part
      Draw-Progress
      if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Force }
      $resp = $null
      $in = $null
      $out = $null
      try {
        $req = [Net.HttpWebRequest]::Create($url)
        $req.UserAgent = 'Alpha11201ModpackInstaller/1.0'
        $req.Timeout = 30000
        $req.ReadWriteTimeout = 60000
        $req.AllowAutoRedirect = $true
        $resp = $req.GetResponse()
        if ([int]$resp.StatusCode -ne 200) { throw ('HTTP ' + [int]$resp.StatusCode) }
        $in = $resp.GetResponseStream()
        $out = [IO.File]::Open($dest, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
        while ($true) {
          $read = $in.Read($script:Buf, 0, $script:Buf.Length)
          if ($read -le 0) { break }
          $out.Write($script:Buf, 0, $read)
          $script:DoneBytes += $read
          $now = [DateTime]::Now.Ticks
          if (($now - $script:LastUiTicks) -ge 500000) {
            $script:LastUiTicks = $now
            Draw-Progress
          }
        }
        $out.Flush()
        $out.Dispose()
        $out = $null
        $in.Dispose()
        $in = $null
        $resp.Close()
        $resp = $null
        Draw-Progress
        return
      } catch {
        $lastMsg = $_.Exception.Message
        if ($out) { try { $out.Dispose() } catch {} ; $out = $null }
        if ($in) { try { $in.Dispose() } catch {} ; $in = $null }
        if ($resp) { try { $resp.Close() } catch {} ; $resp = $null }
        if (Test-Path -LiteralPath $dest) { try { Remove-Item -LiteralPath $dest -Force } catch {} }
        Start-Sleep -Milliseconds 500
      }
    }
    Start-Sleep -Seconds 2
  }
  $script:DoneBytes = $startDone
  throw ((L 'error_download') + $part + ' (' + $lastMsg + ')')
}

function Install-Modpack {
  Initialize-Screen
  Write-Host ('  ' + (L 'fetch_manifest')) -ForegroundColor Gray
  $murls = @(
    ("https://raw.githubusercontent.com/" + $script:Repo + "/" + $script:Branch + "/manifest.json"),
    ("https://github.com/" + $script:Repo + "/raw/" + $script:Branch + "/manifest.json")
  )
  $raw = $null
  $lastErr = ''
  foreach ($u in $murls) {
    try { $raw = Get-UrlText $u; break } catch { $lastErr = $_.Exception.Message }
  }
  if (-not $raw) { throw ((L 'error_manifest') + ' (' + $lastErr + ')') }
  $manifest = $raw | ConvertFrom-Json
  if ($null -eq $manifest -or $null -eq $manifest.files) { throw (L 'error_manifest') }
  $files = @($manifest.files)
  $script:TotalBytes = [long]0
  foreach ($f in $files) { $script:TotalBytes += [long]$f.s }
  $script:DoneBytes = [long]0
  $script:ProgressName = ''
  $script:LastUiTicks = [long]0
  $script:ProgressRow = 6
  try { $script:ProgressRow = [Console]::CursorTop } catch { $script:ProgressRow = 6 }
  for ($i = 0; $i -lt 6; $i++) { Write-Host '' }
  Draw-Progress
  $tempRoot = $env:TEMP
  if (-not $tempRoot) { $tempRoot = [IO.Path]::GetTempPath() }
  $staging = Join-Path $tempRoot ('alpha11201_stage_' + [Guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Force -Path $staging | Out-Null
  try {
    foreach ($f in $files) {
      $rel = Decode-B64Url ([string]$f.n)
      if ($rel -match '(^[/\\])|(^|/|\\)\.\.(/|\\|$)') { throw 'Invalid path in manifest' }
      $relWin = $rel.Replace('/', [IO.Path]::DirectorySeparatorChar)
      $target = Join-Path $staging $relWin
      $parent = Split-Path -Parent $target
      if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
      }
      $parts = @($f.p)
      $fs = $null
      try {
        $fs = [IO.File]::Open($target, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
        $partIdx = 0
        foreach ($part in $parts) {
          $tmp = $target + '.part' + $partIdx
          Download-Part ([string]$part) $tmp
          $pin = [IO.File]::OpenRead($tmp)
          try { $pin.CopyTo($fs) } finally { $pin.Close() }
          if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }
          $partIdx++
        }
      } finally {
        if ($fs) { $fs.Close() }
      }
      $info = Get-Item -LiteralPath $target
      if ([long]$f.s -gt 0 -and $info.Length -ne [long]$f.s) {
        throw ((L 'error_size') + [string]$f.n)
      }
      $h = (Get-FileHash -Algorithm SHA256 -LiteralPath $target).Hash.ToLowerInvariant()
      if ($h -ne ([string]$f.h).ToLowerInvariant()) {
        throw ((L 'error_hash') + [string]$f.n)
      }
    }
    Draw-Progress
    Write-Host ''
    $affected = @()
    foreach ($f in $files) {
      $rel = Decode-B64Url ([string]$f.n)
      $top = ($rel -split '/')[0]
      if ($top -and ($affected -notcontains $top)) { $affected += $top }
    }
    $affected = @($affected | Sort-Object)
    $instance = $script:Instance
    if (-not (Test-Path -LiteralPath $instance -PathType Container)) { throw (L 'path_invalid') }
    if (-not (Test-Path -LiteralPath $script:StateDir)) {
      New-Item -ItemType Directory -Force -Path $script:StateDir | Out-Null
    }
    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $backupDir = Join-Path $script:StateDir ('backup_' + $stamp)
    $suffix = 1
    while (Test-Path -LiteralPath $backupDir) {
      $backupDir = Join-Path $script:StateDir ('backup_' + $stamp + '_' + $suffix)
      $suffix++
    }
    New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
    Write-Host ('  ' + (L 'backup_start')) -ForegroundColor Yellow
    $existed = @()
    foreach ($item in $affected) {
      $src = Join-Path $instance ([string]$item)
      if (Test-Path -LiteralPath $src) {
        $existed += [string]$item
        Write-Host ('    ' + [string]$item)
        $dst = Join-Path $backupDir ([string]$item)
        Copy-Item -LiteralPath $src -Destination $dst -Recurse -Force
      }
    }
    Write-Host ('  ' + (L 'backup_done') + $backupDir) -ForegroundColor Green
    $stateObj = [ordered]@{
      lang = $script:Lang
      launcher = [int]$script:Launcher
      instance = $instance
      installed = $false
      backupDir = $backupDir
      affected = @($affected)
      existed = @($existed)
      installedAt = (Get-Date).ToString('o')
    }
    Write-State $stateObj
    Write-Host ('  ' + (L 'applying')) -ForegroundColor Yellow
    foreach ($item in $affected) {
      $p = Join-Path $instance ([string]$item)
      if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force }
    }
    $children = @(Get-ChildItem -LiteralPath $staging -Force)
    foreach ($child in $children) {
      Copy-Item -LiteralPath $child.FullName -Destination $instance -Recurse -Force
    }
    $stateObj['installed'] = $true
    $stateObj['installedAt'] = (Get-Date).ToString('o')
    Write-State $stateObj
    Write-Host ''
    Write-Host ('  ' + (L 'install_done')) -ForegroundColor Green
    Write-Host ('  ' + $backupDir) -ForegroundColor Gray
  } finally {
    if (Test-Path -LiteralPath $staging) {
      try { Remove-Item -LiteralPath $staging -Recurse -Force } catch {}
    }
  }
  Write-Host ''
  Write-Host ('  ' + (L 'press_exit')) -ForegroundColor Yellow
  try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
}

function Uninstall-Modpack($state) {
  Initialize-Screen
  Write-Host ('  ' + (L 'remembered_title')) -ForegroundColor Cyan
  Write-Host ('  ' + (L 'remembered_lang') + (Lang-Name ([string]$state.lang)))
  $lnum = 0
  try { $lnum = [int]$state.launcher } catch {}
  $lname = ''
  if ($lnum -ge 1 -and $lnum -le 5) { $lname = L ('lname_' + [string]$lnum) }
  else { $lname = [string]$state.launcher }
  Write-Host ('  ' + (L 'remembered_launcher') + $lname)
  Write-Host ('  ' + (L 'remembered_instance') + [string]$state.instance)
  Write-Host ''
  Write-Host ('  ' + (L 'press_uninstall')) -ForegroundColor Yellow
  try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
  Write-Host ''
  Write-Host ('  ' + (L 'uninstall_start')) -ForegroundColor Yellow
  $instance = [string]$state.instance
  $backupDir = [string]$state.backupDir
  $affected = @(Array-Prop $state 'affected')
  $existed = @(Array-Prop $state 'existed')
  if (-not (Test-Path -LiteralPath $instance -PathType Container)) {
    throw ((L 'path_invalid') + ' ' + $instance)
  }
  if ($existed.Count -gt 0 -and (-not (Test-Path -LiteralPath $backupDir -PathType Container))) {
    throw (L 'uninstall_missing_backup')
  }
  foreach ($item in $affected) {
    $p = Join-Path $instance ([string]$item)
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force }
  }
  foreach ($item in $existed) {
    $src = Join-Path $backupDir ([string]$item)
    if (Test-Path -LiteralPath $src) {
      Copy-Item -LiteralPath $src -Destination $instance -Recurse -Force
    }
  }
  if (Test-Path -LiteralPath $backupDir) {
    try { Remove-Item -LiteralPath $backupDir -Recurse -Force } catch {}
  }
  if (Test-Path -LiteralPath $script:StateFile) {
    Remove-Item -LiteralPath $script:StateFile -Force
  }
  Write-Host ('  ' + (L 'uninstall_done')) -ForegroundColor Green
  Write-Host ''
  Write-Host ('  ' + (L 'press_exit')) -ForegroundColor Yellow
  try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
}

try {
  $state = Read-State
  if ($null -ne $state -and ($state.PSObject.Properties.Name -contains 'lang')) {
    $code = [string]$state.lang
    if ($code -eq 'en' -or $code -eq 'pl' -or $code -eq 'ru') { $script:Lang = $code }
    Uninstall-Modpack $state
    exit 0
  }

  Initialize-Screen
  Write-Host ('  ' + (L 'lang_title')) -ForegroundColor Cyan
  Write-Host ''
  Write-Host ('    ' + (L 'lang_en'))
  Write-Host ('    ' + (L 'lang_pl'))
  Write-Host ('    ' + (L 'lang_ru'))
  Write-Host ''
  while ($true) {
    $ans = Read-Host (L 'choose')
    $ans = ([string]$ans).Trim()
    if ($ans -eq '1') { $script:Lang = 'en'; break }
    elseif ($ans -eq '2') { $script:Lang = 'pl'; break }
    elseif ($ans -eq '3') { $script:Lang = 'ru'; break }
    else { Write-Host ('  ' + (L 'invalid')) -ForegroundColor Red }
  }

  Initialize-Screen
  Write-Host ('  ' + (L 'launcher_title')) -ForegroundColor Cyan
  Write-Host ''
  for ($i = 1; $i -le 5; $i++) {
    Write-Host ('    ' + $i + ') ' + (L ('lname_' + [string]$i)))
  }
  Write-Host ''
  while ($true) {
    $ans = Read-Host (L 'choose')
    $ans = ([string]$ans).Trim()
    if ($ans -match '^[1-5]$') { $script:Launcher = [int]$ans; break }
    Write-Host ('  ' + (L 'invalid')) -ForegroundColor Red
  }

  Initialize-Screen
  Write-Host ('  ' + (L 'instance_title')) -ForegroundColor Cyan
  $hint = '%APPDATA%\.minecraft'
  if ($script:Launcher -eq 3) { $hint = '...\instances\<name>\instance' }
  elseif ($script:Launcher -eq 5) { $hint = '...\instances\<name>\minecraft' }
  Write-Host ('  ' + (L 'instance_hint') + ' ' + $hint + ')') -ForegroundColor Gray
  Write-Host ''
  while ($true) {
    $rawPath = Read-Host (L 'instance_prompt')
    $p = ([string]$rawPath).Trim()
    if ($p.StartsWith('& ')) { $p = $p.Substring(2).Trim() }
    if ($p.StartsWith('"') -and $p.EndsWith('"') -and $p.Length -ge 2) { $p = $p.Substring(1, $p.Length - 2) }
    if ($p.StartsWith("'") -and $p.EndsWith("'") -and $p.Length -ge 2) { $p = $p.Substring(1, $p.Length - 2) }
    $p = $p.Trim()
    if (-not $p) {
      Write-Host ('  ' + (L 'path_invalid')) -ForegroundColor Red
      continue
    }
    $p = [Environment]::ExpandEnvironmentVariables($p)
    $full = $null
    try { $full = (Resolve-Path -LiteralPath $p -ErrorAction Stop).ProviderPath } catch { $full = $null }
    if (-not $full -or -not (Test-Path -LiteralPath $full -PathType Container)) {
      Write-Host ('  ' + (L 'path_invalid')) -ForegroundColor Red
      continue
    }
    $script:Instance = $full
    break
  }

  Initialize-Screen
  Write-Host ('  ' + (L 'info_title')) -ForegroundColor Cyan
  $msg = L 'info_text'
  Write-Host ''
  foreach ($line in ($msg -split "`r?`n")) {
    Write-Host ('  ' + $line)
  }
  Write-Host ''
  try {
    [System.Windows.Forms.MessageBox]::Show($msg, (L 'info_title'), [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
  } catch {}
  Write-Host ''
  $cd = L 'countdown'
  $row = 0
  try { $row = [Console]::CursorTop } catch { $row = 0 }
  for ($i = 10; $i -ge 1; $i--) {
    try { [Console]::SetCursorPosition(0, $row) } catch {}
    Write-Host (('  ' + $cd + ' ' + $i.ToString()).PadRight(78)) -ForegroundColor Yellow
    Start-Sleep -Seconds 1
  }
  try { [Console]::SetCursorPosition(0, [Math]::Min($row + 1, [Console]::BufferHeight - 1)) } catch {}
  Write-Host ''
  while ($true) {
    $ans = Read-Host (L 'agree_prompt')
    if ($null -ne $ans -and ([string]$ans).Trim() -eq 'I agree and understand the dangers') { break }
    Write-Host ('  ' + (L 'agree_wrong')) -ForegroundColor Red
  }
  Write-Host ''
  Write-Host ('  ' + (L 'press_install')) -ForegroundColor Green
  try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
  Install-Modpack
  exit 0
} catch {
  Write-Host ''
  Write-Host ('  ' + (L 'error_title') + ': ' + $_.Exception.Message) -ForegroundColor Red
  Write-Host ''
  Write-Host ('  ' + (L 'press_exit')) -ForegroundColor Yellow
  try { [Console]::ReadKey($true) | Out-Null } catch { try { Read-Host | Out-Null } catch {} }
  exit 1
}
exit 0

#__PS_END__
