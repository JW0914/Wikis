# Note: Launches Microsoft Edge with specific flags to prevent throttling of
#       JavaScript execution and background processes, sets maximum old space
#       size for the V8 JavaScript engine to 8MB, and exposes garbage collector.

# To prevent chat window lag once the chat is open:
  # 1. Ctrl+Shift+I to open DevTools
  # 2. Navigate to Console tab
  # 3. Paste the following code and press Enter:
       # 1. Monitors DOM size:
            # document.querySelectorAll('*').length
       # 2. Once DOM size exceeds 15k, run the following code to clear the DOM:
            # This will clear the window, simply refresh the page
            # document.body.replaceChildren();
       # 4. To prevent chat window lag once the chat is open, you can also run the following code in the console:
            # setInterval(() => { if (document.querySelectorAll('*').length > 15000) { document.body.replaceChildren(); } }, 1000);

Start-Process "msedge.exe" -ArgumentList @(
  "--js-flags=`"--max-old-space-size=8192 --expose-gc`"",
  "--disable-renderer-backgrounding",
  "--disable-background-timer-throttling",
  "--disable-backgrounding-occluded-windows",
  "https://gemini.google.com"
)

