async function loadFile() {
    const response = await  fetch('../الأدوات/لغة.ض');
    return await response.text();
}

const content = await loadFile();

