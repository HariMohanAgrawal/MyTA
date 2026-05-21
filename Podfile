# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'MyTA' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!
  
  # Pods for MyTA
  pod 'Alamofire'
  pod 'ReachabilitySwift'
  pod 'IQKeyboardManagerSwift'
  pod 'SwiftyJSON'
  pod ‘MBProgressHUD’
  pod 'DropDown'
  pod 'SDWebImage'
  
  #Pods for Firebase
  pod 'Firebase/Core'
  pod 'Firebase/Messaging'
  pod 'Firebase/Auth'
  
  #Other Pods
  pod 'LGSideMenuController'
  pod "SwiftSignatureView"
  pod 'FRHyperLabel'
  pod 'ImageSlideshow'

  post_install do |installer|
    installer.pods_project.build_configurations.each do |config|
      config.build_settings.delete('CODE_SIGNING_ALLOWED')
      config.build_settings.delete('CODE_SIGNING_REQUIRED')
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0' #set your minimum version your all pods will set to mininum 13.1 version :-)
    end
  end
  
  target 'MyTATests' do
    inherit! :search_paths
    # Pods for testing
  end
  
  target 'MyTAUITests' do
    # Pods for testing
  end
  
end
