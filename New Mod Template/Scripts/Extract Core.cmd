
cd %~dp0\..

xcopy ".\SharedProject\SharedSource" ".\Core\Source Code\Shared\" /s /i /y
xcopy ".\ClientProject\ClientSource" ".\Core\Source Code\Client\" /s /i /y
xcopy ".\ServerProject\ServerSource" ".\Core\Source Code\Server\" /s /i /y

xcopy ".\BuildSpecific" ".\Core\BuildSpecific\" /s /i /y

copy ".\filelist.xml" ".\Core\filelist.xml"
copy ".\ContentPackageBuilder\ModConfig.xml" ".\Core\ModConfig.xml"
copy ".\ContentPackageBuilder\PluginInfo.xml" ".\Core\PluginInfo.xml"