# scientificcalculator

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# Setting Up Application To Launch on Mobile device Wirelessly and USB


Step 1: Enable Developer Options & USB Debugging on your Pixel 7

1. Go to Settings → About phone
2. Tap Build number 7 times (you'll see "You are now a developer!")
3. Go back to Settings → System → Developer options
4. Enable USB debugging
5. Enable Wireless debugging


Step 2: Connect via USB first (required for initial pairing)
Connect your Pixel 7 to your computer with a USB cable, then run:


``adb devices``
ADB (Android Debug Bridge) isn't installed. Let me install it for you:


``sudo apt install adb -y``
Great! ADB is now installed. Now follow these steps:


📱 Step-by-Step Instructions:
1. Connect your Pixel 7 via USB cable to your computer
2. Check if it's detected:

``adb devices``
The device isn't showing up yet. Please do the following:

On your Pixel 7:

1. Connect the USB cable to your computer
2. When you see the notification "USB for file transfer", tap it
3. Select "File Transfer" or "PTP"
4. You may see a popup asking "Allow USB debugging?" - tap "Allow"



Then run this to check again:

``adb devices``
Once your device shows up, run this to enable wireless connection:

# Get your phone's IP address (on phone: Settings → About phone → IP address)# Or run this command to find it:

``adb shell ip addr show wlan0 | grep 'inet '``

# Enable TCP/IP mode on port 5555

``adb tcpip 5555``

# Connect wirelessly (replace PHONE_IP with your actual IP)

``adb connect PHONE_IP:5555# ``

Now you can disconnect the USB cable!

After connecting wirelessly, verify with:

``flutter devices``

Finally, run your app:

``flutter run``

Quick tip: Once connected wirelessly, your Pixel 7 will stay connected until you restart it or change networks. Just make sure both devices are on the same Wi-Fi network!