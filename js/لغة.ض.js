const response = await fetch('../الأدوات/لغة.ض');
window.fileContent = await response.text();

window.dispatchEvent(new Event('fileLoaded'));


