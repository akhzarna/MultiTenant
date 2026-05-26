import re

def update_file(path, regex_pattern):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()

    new_plain_logic = r'''// ──── PLAIN JSON VIEWER ────
let plainNavStack = [];

function renderPlainHome(s, db) {
    const rootData = Array.isArray(db) ? db : (db.items || db.data || db);
    plainNavStack = [{ path: APP_NAME_JS || 'Data Viewer', data: rootData }];
    renderPlainStackNode();
}

function renderPlainStackNode() {
    const current = plainNavStack[plainNavStack.length - 1];
    const depth = plainNavStack.length - 1;
    const isRoot = depth === 0;
    
    document.querySelectorAll('.screen').forEach(el => el.classList.remove('active'));
    
    let screenId = 'screen-plain-' + depth;
    let s = document.getElementById(screenId);
    if (!s) {
        s = document.createElement('div');
        s.className = 'screen';
        s.id = screenId;
        document.getElementById('appBody').appendChild(s);
    }
    
    const title = current.path;
    setBar(title, !isRoot, '');
    
    const backBtn = document.getElementById('backBtn');
    if (!isRoot) {
        backBtn.onclick = () => {
            plainNavStack.pop();
            renderPlainStackNode();
        };
    } else {
        backBtn.onclick = window.goBack || (() => {});
    }

    let html = '';
    
    if (Array.isArray(current.data)) {
        html += `<div class="search-bar-wrap" style="padding:12px 16px;"><input class="search-bar" style="margin:0;width:100%;" placeholder="Search ${current.data.length} items..." oninput="searchPlainNode(this.value, '${screenId}')"></div>`;
        html += `<div class="plain-list-container" style="padding:0 16px;">`;
        current.data.forEach((item, idx) => {
            let itemTitle = 'Item ' + (idx + 1);
            let itemSub = '';
            if (typeof item === 'object' && item !== null) {
                const keys = Object.keys(item);
                itemTitle = item.id || item.title || item.name || item.label || keys[0] || itemTitle;
                const subKeys = keys.filter(k => k !== 'id' && k !== 'title' && k !== 'name' && k !== 'label' && typeof item[k] !== 'object');
                if (subKeys.length > 0) itemSub = String(item[subKeys[0]]).substring(0, 40);
                if (subKeys.length > 1) itemSub += ' · ' + String(item[subKeys[1]]).substring(0, 40);
            } else {
                itemTitle = String(item);
            }
            html += `<div class="list-item plain-node-item" data-raw='${JSON.stringify(item).replace(/'/g, "&apos;").replace(/</g, "&lt;")}' onclick="pushPlainNode('${idx}')" style="cursor:pointer;background:rgba(255,255,255,0.03);border-radius:12px;margin-bottom:8px;border:1px solid var(--border);">
                <div class="item-icon" style="width:32px;height:32px;border-radius:8px;background:rgba(99,102,241,0.1);color:var(--primary);font-weight:700;display:flex;align-items:center;justify-content:center;flex-shrink:0;">${idx + 1}</div>
                <div class="list-item-body" style="margin-left:12px;flex:1;">
                    <h4 style="font-size:14px;font-weight:600;color:var(--text);margin-bottom:2px;">${itemTitle}</h4>
                    ${itemSub ? `<p style="font-size:11px;color:var(--text3);">${itemSub}</p>` : ''}
                </div>
                <span style="color:var(--text3);font-size:18px;">›</span>
            </div>`;
        });
        html += `</div>`;
    } else if (typeof current.data === 'object' && current.data !== null) {
        html += `<div style="padding:16px;">`;
        const entries = Object.entries(current.data);
        entries.forEach(([k, v]) => {
            if (typeof v === 'object' && v !== null) {
                const count = Array.isArray(v) ? v.length + ' items' : Object.keys(v).length + ' properties';
                html += `<div class="list-item" onclick="pushPlainNode('${k}')" style="cursor:pointer;background:rgba(99,102,241,0.05);border-radius:12px;margin-bottom:12px;border:1px solid rgba(99,102,241,0.2);">
                    <div class="item-icon" style="width:36px;height:36px;border-radius:10px;background:var(--primary);color:#fff;font-weight:700;display:flex;align-items:center;justify-content:center;flex-shrink:0;font-size:18px;">📂</div>
                    <div class="list-item-body" style="margin-left:12px;flex:1;">
                        <h4 style="color:var(--text);font-size:15px;font-weight:700;margin-bottom:2px;">${k}</h4>
                        <p style="font-size:11px;color:var(--text3);">${count}</p>
                    </div>
                    <span style="color:var(--primary);font-size:18px;">›</span>
                </div>`;
            } else {
                html += `<div style="margin-bottom:16px;">
                    <h3 style="font-size:11px;font-weight:800;color:var(--primary);text-transform:uppercase;letter-spacing:0.06em;margin-bottom:6px;">${k}</h3>
                    <div style="font-size:14px;color:var(--text);background:rgba(255,255,255,0.03);padding:14px;border-radius:12px;border:1px solid var(--border);word-break:break-word;line-height:1.6;">${v !== null ? String(v) : '<span style="opacity:0.5;">null</span>'}</div>
                </div>`;
            }
        });
        html += `</div>`;
    } else {
        html += `<div style="padding:24px;text-align:center;font-size:16px;line-height:1.6;color:var(--text2);">${current.data}</div>`;
    }
    
    s.innerHTML = html;
    s.classList.add('active');
}

window.pushPlainNode = function(key) {
    const current = plainNavStack[plainNavStack.length - 1];
    plainNavStack.push({ path: key, data: current.data[key] });
    renderPlainStackNode();
};

window.searchPlainNode = function(val, screenId) {
    const q = val.toLowerCase();
    const items = document.getElementById(screenId).querySelectorAll('.plain-node-item');
    items.forEach(el => {
        const raw = el.getAttribute('data-raw').toLowerCase();
        el.style.display = raw.includes(q) ? 'flex' : 'none';
    });
};
'''

    pattern = re.compile(regex_pattern, re.DOTALL)
    
    if not pattern.search(content):
        print(f'Pattern not found in {path}')
        return

    # Keep the trailing match group
    new_content = pattern.sub(new_plain_logic + r'\n// ─── \1 ───', content)
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    
    print(f'Successfully updated {path}')

# Let's fix web_preview.html which has the old format
update_file('templates/flutter_quran_base/web_preview.html', r'function renderPlainHome\(s, db\).*?// ─── (QURAN) ───')
