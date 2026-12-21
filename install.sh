#!/data/data/com.termux/files/usr/bin/bash

echo "🔄 Termux और Git अपडेट हो रहा है..."
pkg update -y && pkg install git -y

echo "📁 स्टोरेज परमिशन सेट हो रही है..."
termux-setup-storage
sleep 2

# जिस फोल्डर से यह स्क्रिप्ट चल रही है, उसका असली पाथ ले लें
REPO_DIR="$(pwd)"

echo "⚙️ Git सेटअप किया जा रहा है..."
git config --global --add safe.directory "$REPO_DIR"
git config --global credential.helper store

# बार-बार इस्तेमाल के लिए 'pushapp' शॉर्टकट को परमानेंट सेव करना (~/.bashrc में)
sed -i '/alias pushapp=/d' ~/.bashrc 2>/dev/null
echo "alias pushapp='cd \"$REPO_DIR\" && git add . && git commit -m \"auto update\" && git push'" >> ~/.bashrc

# शॉर्टकट को तुरंत एक्टिव करना
source ~/.bashrc

echo ""
echo "✅ सेटअप पूरा हो गया!"
echo "👉 अब जब भी MT Manager में फाइल एडिट करें, बस Termux में 'pushapp' लिखकर Enter दबाएं।"
echo "⚠️ पहली बार 'pushapp' चलाने पर यह आपका GitHub Username और Token (Password की जगह) मांगेगा।"
