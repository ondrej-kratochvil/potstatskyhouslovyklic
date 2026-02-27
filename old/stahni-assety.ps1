# Skript pro stažení obrázků a dokumentů z původního webu PHK
# Spouštět z kořene projektu: .\old\stahni-assety.ps1

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$mirrorDir = Join-Path $scriptDir "mirror"
$imgDir = Join-Path $mirrorDir "img"
$imgFullDir = Join-Path $imgDir "full"
$docsDir = Join-Path $mirrorDir "docs"

if (-not (Test-Path $imgFullDir)) { New-Item -ItemType Directory -Path $imgFullDir -Force | Out-Null }

$urls = @(
    # Obrázky - hlavička a stránky
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000020-7ca217d9c4/hlavika-webu.jpg?ph=f9ea1d9d61"; file = "img"; name = "hlavika-webu.jpg" },
    # Obrázky - autorka
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000725-3237733319/Irena%20Kr%C5%A1kov%C3%A1.png"; file = "img"; name = "Irena-Krskova.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000892-44ebd44ec0/Foto%20PHK%20na%20FB%2023.12.2020.png"; file = "img"; name = "Foto-PHK-na-FB-23.12.2020.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000720-1a2581b1f0/IMG_1260.jpg"; file = "img"; name = "IMG_1260.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000001-55e8e56e2d/potstatsky-houslovy-klic-foto1.jpg"; file = "img"; name = "potstatsky-houslovy-klic-foto1.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000702-dc678de5b9/Rozhlas_rozhovor.png"; file = "img"; name = "Rozhlas_rozhovor.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000711-6de066fd44/Rekord_Irena_Kr%C5%A1kov%C3%A1_2015_zm_1_ZM.jpg"; file = "img"; name = "Rekord_Irena_Krskova_2015.jpg" },
    # Obrázky - hlavní stránka (index/home)
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000700-5c3835d325/Chozeni_ukazka.png"; file = "img"; name = "Chozeni_ukazka.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000707-667f268108/Hrusky_ukazka_1_zm.png"; file = "img"; name = "Hrusky_ukazka_1_zm.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000698-33226341c1/Spolecne_foto_web.png"; file = "img"; name = "Spolecne_foto_web.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000881-10f4710f49/PHK%202019_Spolecne%20foto_IMG_7263.jpg"; file = "img"; name = "PHK_2019_Spolecne_foto_IMG_7263.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000882-7e0f07e0f3/PHK%202019_Chuze%20po%20notach_ucastnici_IMG_6755.jpg"; file = "img"; name = "PHK_2019_Chuze_po_notach_ucastnici_IMG_6755.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000887-eaf7deaf80/IMG_4930.JPG"; file = "img"; name = "IMG_4930.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000884-6aee66aee8/PHK%202019_chuze%20po%20notach%20MS_IMG_6654.jpg"; file = "img"; name = "PHK_2019_chuze_po_notach_MS_IMG_6654.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000888-1d0b81d0ba/PHK%202019_chuze%20po%20notach_2_IMG_6704.jpg"; file = "img"; name = "PHK_2019_chuze_po_notach_2_IMG_6704.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000886-87e1087e13/Irena%20Krskova_2014_Senior%20roku.jpg"; file = "img"; name = "Irena-Krskova_2014_Senior-roku.jpg" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000721-9af8d9bf2e/Obr%C3%A1zek1.png"; file = "img"; name = "Obrazek1.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200001059-359b1359b3/sensio_izus_eos_prozus19.png"; file = "img"; name = "sensio_izus_eos_prozus19.png" },
    # Obrázky - ohlasy
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000726-b1a54b2a68/Screenshot%202019-02-24%2010.32.44.png"; file = "img"; name = "Screenshot_2019-02-24_10.32.44.png" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000727-2db002ea9e/IMG_5100%20(kopie)dominik.jpg"; file = "img"; name = "IMG_5100-kopie-dominik.jpg" },
    # Program
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200001090-b2685b2687/Bez%20n%C3%A1zvu.jpg"; file = "img"; name = "Bez-nazvu.jpg" },
    # Fotogalerie - náhledy
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000045-c5a78c6a15-public/03-DSC08794.jpg"; file = "img"; name = "03-DSC08794.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000039-f389e00600-public/04-DSC08797.jpg"; file = "img"; name = "04-DSC08797.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000055-410ec4208d-public/05-DSC08820.jpg"; file = "img"; name = "05-DSC08820.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000040-2c0e62d081-public/06-DSC08827.jpg"; file = "img"; name = "06-DSC08827.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000083-db131dc0d2-public/08-DSC08855.jpg"; file = "img"; name = "08-DSC08855.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000081-abf1eacebd-public/09-DSC08864.jpg"; file = "img"; name = "09-DSC08864.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000084-8351e844c3-public/10-DSC08867.jpg"; file = "img"; name = "10-DSC08867.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000082-496f34a68d-public/11-DSC08868.jpg"; file = "img"; name = "11-DSC08868.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000092-6868a6962b-public/12-DSC08872.jpg"; file = "img"; name = "12-DSC08872.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000089-609f361992-public/13-DSC08875.jpg"; file = "img"; name = "13-DSC08875.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000086-ec699ed638-public/14-DSC08883.jpg"; file = "img"; name = "14-DSC08883.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000087-840e185080-public/15-DSC08888.jpg"; file = "img"; name = "15-DSC08888.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000096-8e2788f216-public/21-DSC08941.jpg"; file = "img"; name = "21-DSC08941.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000095-0c0b40d053-public/23-DSC08961.jpg"; file = "img"; name = "23-DSC08961.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000094-65c1866bbc-public/24-DSC08987.jpg"; file = "img"; name = "24-DSC08987.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000093-7c1367d103-public/25-DSC08995.jpg"; file = "img"; name = "25-DSC08995.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000099-7e18b7f12a-public/26-DSC09002.jpg"; file = "img"; name = "26-DSC09002.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000100-2368624624-public/27-DSC09012.jpg"; file = "img"; name = "27-DSC09012.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000101-464a047440-public/28-DSC09017.jpg"; file = "img"; name = "28-DSC09017.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000102-32e7733e16-public/29-DSC09021.jpg"; file = "img"; name = "29-DSC09021.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000106-3d3ed3e38a-public/33-DSC09086.jpg"; file = "img"; name = "33-DSC09086.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000107-c4239c51d7-public/34-DSC09089.jpg"; file = "img"; name = "34-DSC09089.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000108-ad651ae5f8-public/35-DSC09093.jpg"; file = "img"; name = "35-DSC09093.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000109-e67a1e7740-public/36-DSC09108.jpg"; file = "img"; name = "36-DSC09108.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000110-7005070fee-public/37-DSC09110.jpg"; file = "img"; name = "37-DSC09110.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000111-c9fd8caf79-public/38-DSC09115.jpg"; file = "img"; name = "38-DSC09115.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000112-6110e620af-public/39-DSC09122.jpg"; file = "img"; name = "39-DSC09122.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000113-2d71f2e6c2-public/40-DSC09131.jpg"; file = "img"; name = "40-DSC09131.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000114-29aee2aa90-public/41-DSC09133.jpg"; file = "img"; name = "41-DSC09133.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000115-a3772a4711-public/42-DSC09136.jpg"; file = "img"; name = "42-DSC09136.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000116-3896739905-public/43-DSC09138.jpg"; file = "img"; name = "43-DSC09138.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000117-0b6390c5d7-public/44-DSC09145.jpg"; file = "img"; name = "44-DSC09145.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000118-7ad627bd07-public/45-DSC09167.jpg"; file = "img"; name = "45-DSC09167.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/system_preview_small_200000119-2dd242ecc4-public/46-DSC09182.jpg"; file = "img"; name = "46-DSC09182.jpg" },
    # Fotogalerie - plné rozlišení (pro zobrazení po kliknutí na miniaturu)
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000045-c5a78c6a15/03-DSC08794.jpg"; file = "img_full"; name = "03-DSC08794.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000039-f389e00600/04-DSC08797.jpg"; file = "img_full"; name = "04-DSC08797.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000055-410ec4208d/05-DSC08820.jpg"; file = "img_full"; name = "05-DSC08820.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000040-2c0e62d081/06-DSC08827.jpg"; file = "img_full"; name = "06-DSC08827.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000083-db131dc0d2/08-DSC08855.jpg"; file = "img_full"; name = "08-DSC08855.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000081-abf1eacebd/09-DSC08864.jpg"; file = "img_full"; name = "09-DSC08864.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000084-8351e844c3/10-DSC08867.jpg"; file = "img_full"; name = "10-DSC08867.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000082-496f34a68d/11-DSC08868.jpg"; file = "img_full"; name = "11-DSC08868.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000092-6868a6962b/12-DSC08872.jpg"; file = "img_full"; name = "12-DSC08872.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000089-609f361992/13-DSC08875.jpg"; file = "img_full"; name = "13-DSC08875.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000086-ec699ed638/14-DSC08883.jpg"; file = "img_full"; name = "14-DSC08883.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000087-840e185080/15-DSC08888.jpg"; file = "img_full"; name = "15-DSC08888.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000096-8e2788f216/21-DSC08941.jpg"; file = "img_full"; name = "21-DSC08941.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000095-0c0b40d053/23-DSC08961.jpg"; file = "img_full"; name = "23-DSC08961.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000094-65c1866bbc/24-DSC08987.jpg"; file = "img_full"; name = "24-DSC08987.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000093-7c1367d103/25-DSC08995.jpg"; file = "img_full"; name = "25-DSC08995.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000099-7e18b7f12a/26-DSC09002.jpg"; file = "img_full"; name = "26-DSC09002.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000100-2368624624/27-DSC09012.jpg"; file = "img_full"; name = "27-DSC09012.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000101-464a047440/28-DSC09017.jpg"; file = "img_full"; name = "28-DSC09017.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000102-32e7733e16/29-DSC09021.jpg"; file = "img_full"; name = "29-DSC09021.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000106-3d3ed3e38a/33-DSC09086.jpg"; file = "img_full"; name = "33-DSC09086.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000107-c4239c51d7/34-DSC09089.jpg"; file = "img_full"; name = "34-DSC09089.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000108-ad651ae5f8/35-DSC09093.jpg"; file = "img_full"; name = "35-DSC09093.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000109-e67a1e7740/36-DSC09108.jpg"; file = "img_full"; name = "36-DSC09108.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000110-7005070fee/37-DSC09110.jpg"; file = "img_full"; name = "37-DSC09110.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000111-c9fd8caf79/38-DSC09115.jpg"; file = "img_full"; name = "38-DSC09115.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000112-6110e620af/39-DSC09122.jpg"; file = "img_full"; name = "39-DSC09122.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000113-2d71f2e6c2/40-DSC09131.jpg"; file = "img_full"; name = "40-DSC09131.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000114-29aee2aa90/41-DSC09133.jpg"; file = "img_full"; name = "41-DSC09133.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000115-a3772a4711/42-DSC09136.jpg"; file = "img_full"; name = "42-DSC09136.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000116-3896739905/43-DSC09138.jpg"; file = "img_full"; name = "43-DSC09138.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000117-0b6390c5d7/44-DSC09145.jpg"; file = "img_full"; name = "44-DSC09145.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000118-7ad627bd07/45-DSC09167.jpg"; file = "img_full"; name = "45-DSC09167.jpg" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000119-2dd242ecc4/46-DSC09182.jpg"; file = "img_full"; name = "46-DSC09182.jpg" },
    # Dokumenty
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000890-77add77ade/PHK_2021_prihlaska_informace.doc"; file = "docs"; name = "PHK_2021_prihlaska_informace.doc" },
    @{ url = "https://f9ea1d9d61.cbaul-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200000893-4f19d4f19f/De%CC%8Ctsky%CC%81%20pe%CC%8Cvecky%CC%81%20sbor%20%20na%20vy%CC%81s%CC%8Cku%20(1).pdf"; file = "docs"; name = "Detsky-pevecky-sbor-Slunicko-1990.pdf" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200001086-baf37baf39/PHK%202025%20-%20Informace%20a%20p%C5%99ihl%C3%A1%C5%A1ka%20(1).doc"; file = "docs"; name = "PHK_2025_Informace_a_prihlaska.doc" },
    @{ url = "https://f9ea1d9d61.clvaw-cdnwnd.com/98c52d7eee4372534f3b5d5d67b7af0d/200001087-12d9b12d9d/PHK%202025%20-%20Informace%20a%20p%C5%99ihl%C3%A1%C5%A1ka%20(1).pdf"; file = "docs"; name = "PHK_2025_Informace_a_prihlaska.pdf" }
)

$ok = 0
$fail = 0

foreach ($item in $urls) {
    $outDir = if ($item.file -eq "img") { $imgDir } elseif ($item.file -eq "img_full") { $imgFullDir } else { $docsDir }
    $outPath = Join-Path $outDir $item.name
    try {
        curl.exe -s -k -L -o $outPath $item.url 2>$null
        if ((Test-Path $outPath) -and ((Get-Item $outPath).Length -gt 0)) {
            $ok++
            Write-Host "OK: $($item.name)"
        } else {
            $fail++
            Write-Host "CHYBA: $($item.name)"
        }
    } catch {
        $fail++
        Write-Host "CHYBA: $($item.name) - $_"
    }
}

Write-Host "`nHotovo: $ok uspesnych, $fail chyb"
