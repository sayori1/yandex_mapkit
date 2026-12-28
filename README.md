# yandex_mapkit

A flutter plugin for displaying yandex maps on iOS and Android.

|             | Android |   iOS   |
|-------------|---------|---------|
| __Support__ | SDK 26+ | iOS 15+ |

__Disclaimer__: This project uses Yandex Mapkit which belongs to Yandex  
When using Mapkit refer to these [terms of use](https://yandex.com/dev/mapkit/doc/en/conditions)

## Features

* [X] Working with Placemarks/Polylines/Polygons/Circles - adding, updating, removing, tap events, styling
* [X] Working with collections of map objects and clusters
* [X] Setting map bounds and limiting user interactions
* [X] Showing current user location
* [X] Address suggestions
* [X] Basic driving/bicycle/pedestrian routing
* [X] Basic address direct/reverse search
* [X] Working with geo objects
* [X] Support for both lite and full variants

## Getting Started

### Generate your API Key

1. Go to https://developer.tech.yandex.ru/services/
2. Create a `MapKit Mobile SDK` key

### Initialization

Call `YandexMapkit.initialize` once the key is available. It can be fetched from your backend at runtime.

```dart
await YandexMapkit.initialize(apiKey: 'YOUR_API_KEY');
```

* `YandexMap` stays empty until initialization completes and then shows the map automatically
* Search, suggest and routing APIs must be called only after initialization
* MapKit accepts one key per process: later calls return `false` if the key differs from the applied one
* Locale is optional and is still set natively before initialization with `YMKMapKit.setLocale` / `MapKitFactory.setLocale` (on Android this needs `com.yandex.android:maps.mobile` in your app dependencies)

### Setup for iOS

* Specify your desired variant of native library using environment variable `YANDEX_MAPKIT_VARIANT`  

Available options: `lite` and `full`. `navikit` variant is currently not supported.  
Defaults to `lite`.  
After changing `YANDEX_MAPKIT_VARIANT` you need to invalidate Xcode cache using  

```bash
rm -rf ~/Library/Developer/Xcode/DerivedData
```

### Setup for Android

* Specify your desired variant of native library.  

Available options: `lite` and `full`. `navikit` variant is currently not supported.  
Defaults to `lite`.  

Add the following line to `android/gradle.properties`

```groovy
yandexMapkit.variant=<YOUR_DESIRED_VARIANT>
```

* In your `android/app/src/main/AndroidManifest.xml`

Add permissions `<uses-permission android:name="android.permission.INTERNET"/>` and `<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>`

Find `application` tag and replace `android:name` to the name of your custom application class prefixed by a dot `.`.
In the end it should look like the following

```xml
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <application
      android:name=".MainApplication" >
```

### Usage

For usage examples refer to example [app](https://github.com/Unact/yandex_mapkit/tree/master/example)

![image](https://github.com/Unact/yandex_mapkit/assets/8961745/eba23fa6-1381-4a3f-98cd-47d3346a767b)

### Additional remarks

#### Language

YandexMapkit always works with __one language__ only.  
Due to native constraints after the application is launched it can't be changed.

#### Android. Hybrid Composition

By default android views are rendered using [Hybrid Composition](https://flutter.dev/docs/development/platform-integration/platform-views).  
To render the `YandexMap` widget on Android using Virtual Display(old composition), set AndroidYandexMap.useAndroidViewSurface to false.  
Place this anywhere in your code, before using `YandexMap` widget.  

```dart
AndroidYandexMap.useAndroidViewSurface = false;
```
