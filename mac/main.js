// Mac app shell for bheja frAI. It only opens the bundled page (site/index.html).
// Glossary links open in a second app window. Web links open in the default browser.
const { app, BrowserWindow, Menu, nativeTheme, shell } = require('electron');
const path = require('path');

const PAGE = path.join(__dirname, 'site', 'index.html');

function isWeb(url) {
  try { const p = new URL(url).protocol; return p === 'https:' || p === 'http:'; } catch (e) { return false; }
}

function openWindow(opts) {
  const win = new BrowserWindow(Object.assign({
    width: 1180, height: 860, minWidth: 360, minHeight: 520,
    title: 'bheja frAI', titleBarStyle: 'hiddenInset',
    backgroundColor: nativeTheme.shouldUseDarkColors ? '#101F23' : '#EAF3F1',
    webPreferences: { contextIsolation: true, sandbox: true, nodeIntegration: false }
  }, opts || {}));
  win.webContents.setWindowOpenHandler(({ url }) => {
    if (url.startsWith('file://')) return { action: 'allow', overrideBrowserWindowOptions: { width: 900, height: 820, title: 'bheja frAI' } };
    if (isWeb(url)) shell.openExternal(url);
    return { action: 'deny' };
  });
  win.webContents.on('will-navigate', (e, url) => {
    if (!url.startsWith('file://')) { e.preventDefault(); if (isWeb(url)) shell.openExternal(url); }
  });
  return win;
}

function createMain() {
  const win = openWindow();
  win.loadFile(PAGE);
  return win;
}

function buildMenu() {
  const t = [
    { role: 'appMenu' },
    { role: 'editMenu' },
    { label: 'View', submenu: [
      { role: 'reload' }, { role: 'togglefullscreen' }, { type: 'separator' },
      { role: 'resetZoom' }, { role: 'zoomIn' }, { role: 'zoomOut' } ] },
    { role: 'windowMenu' }
  ];
  Menu.setApplicationMenu(Menu.buildFromTemplate(t));
}

app.whenReady().then(() => {
  buildMenu();
  createMain();
  app.on('activate', () => { if (BrowserWindow.getAllWindows().length === 0) createMain(); });
});
app.on('window-all-closed', () => { app.quit(); });
