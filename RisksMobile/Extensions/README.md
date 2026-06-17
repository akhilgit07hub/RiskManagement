# How to enable IntelliSense and Code Navigation in VSCode 

Having extensions under metadata definition would allow them to be bundled into your metadata bundle (MDK app) during deployment process and be updated as part of App Update via SAP Cloud Platform Mobile Services. 

During you develop an extension, you might need to import some librarys from MDK sdk or Nativescript. These libs will be packed into bundle.js so that paths of imported libs must be the current directory path “./folder_name/class_name”, e.g. ‘./controls/IControl’. Unfortunately, developers will cannot use IntelliSense and Code Navigation in VSCode due to the wrong import path.

To solve the issue, you can customize two files: [tsconfig.json](tsconfig.json) and [references.d.ts](references.d.ts).

## tsconfig.json
```
{
    "compilerOptions": {
        "module": "commonjs",
        "target": "es5",
        "noEmitHelpers": true,
        "lib": [
            "es6",
            "dom"
        ],        
        "baseUrl": "../../../../../sdk/src/SnowblindClientApplication",
        "paths": {
            "*": ["app/*"],
            "mdk-sap":["./node_modules/mdk-sap"],
            "mdk-core/*": ["./modules/mdk-core/*"],
            "tns-core-modules/*": ["./node_modules/tns-core-modules/*"]
        }
    }
}
```
You only need to customize a property "***baseUrl***" in the json file. The "***baseUrl***" should be pointed your MDK client path. Then, you can find that both IntelliSense and Code Navigation can work in VSCode if the "***baseUrl***" is set correctlly.
  
## reference.d.ts
***template***
```
/// <reference path="{path-to-yourMDKClientFolder}/node_modules/tns-platform-declarations/ios.d.ts" />
/// <reference path="{path-to-yourMDKClientFolder}/node_modules/tns-platform-declarations/android-23.d.ts" />
```
***example***
```
/// <reference path="../../../../../sdk/src/SnowblindClientApplication/node_modules/tns-platform-declarations/ios.d.ts" />
/// <reference path="../../../../../sdk/src/SnowblindClientApplication/node_modules/tns-platform-declarations/android-23.d.ts" />
```
The file supports IntelliSense and Code Navigation if you want to refer some Nativescript build-in types, such as: UIImageView, CGRect, WKWebView and so on. You need to change paths to your MDK client path. 

You don't need to change anything or delete the file if you don't have any reference to build-in types of Nativescript in your extensions.