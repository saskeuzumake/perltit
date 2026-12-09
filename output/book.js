(() => {
  const chapters = [
    ['ch01_intro.html', 'Введение'], ['ch02_syntax.html', 'Синтаксис'],
    ['ch03_data.html', 'Массивы и хеши'], ['ch04_operators.html', 'Операторы'],
    ['ch05_subroutines.html', 'Подпрограммы'], ['ch06_references.html', 'Ссылки'],
    ['ch07_structures.html', 'Структуры'], ['ch08_regex.html', 'Регулярные выражения'],
    ['ch09_files.html', 'Файлы'], ['ch10_special_vars.html', 'Переменные'],
    ['ch11_modules.html', 'Модули'], ['ch12_oop.html', 'ООП'],
    ['ch13_style_traps.html', 'Стиль'], ['ch14_security_debug.html', 'Безопасность'],
    ['ch15_unicode.html', 'Unicode'], ['ch16_pack.html', 'Упаковка'],
    ['ch17_portability.html', 'Переносимость'], ['ch18_ipc.html', 'IPC'],
    ['ch19_unicode_cookbook.html', 'Unicode-рецепты'], ['ch20_perlrun.html', 'Запуск Perl'],
    ['ch21_functions.html', 'Функции'], ['ch22_regex_reference.html', 'Regex-справочник'],
    ['ch23_diagnostics.html', 'Диагностика'], ['ch24_debugger.html', 'Отладчик']
  ];

  const themes = [
    ['style.css', 'Книжная'], ['style-paper.css', 'Бумажная'], ['style-night.css', 'Ночная']
  ];
  const current = location.pathname.split(/[\\/]/).pop();
  const chapterIndex = chapters.findIndex(([file]) => file === current);

  function addToolbar() {
    const bar = document.createElement('div');
    bar.className = 'book-toolbar';
    bar.innerHTML = '<a href="index.html">⌂ Оглавление</a>';
    const theme = document.createElement('label');
    theme.innerHTML = 'Тема <select aria-label="Тема оформления"></select>';
    const select = theme.querySelector('select');
    themes.forEach(([file, name]) => {
      const option = new Option(name, file);
      select.add(option);
    });
    const saved = localStorage.getItem('perl-book-theme') || 'style-paper.css';
    select.value = saved;
    select.addEventListener('change', () => {
      localStorage.setItem('perl-book-theme', select.value);
      document.querySelector('link[rel="stylesheet"]').href = select.value;
    });
    bar.append(theme);
    if (chapterIndex >= 0) {
      const nav = document.createElement('span');
      nav.className = 'chapter-switch';
      if (chapterIndex > 0) nav.innerHTML += `<a href="${chapters[chapterIndex - 1][0]}">← ${chapters[chapterIndex - 1][1]}</a>`;
      if (chapterIndex < chapters.length - 1) nav.innerHTML += `<a href="${chapters[chapterIndex + 1][0]}">${chapters[chapterIndex + 1][1]} →</a>`;
      bar.append(nav);
    }
    document.body.prepend(bar);
  }

  function sectionTitleCleanup() {
    document.querySelectorAll('h2').forEach(h => {
      const text = h.textContent.trim();
      if (/^(Выжимка|Подробный перевод|Cookbook: рабочие примеры)$/.test(text)) h.hidden = true;
      if (text === 'Нюансы и подводные камни') h.textContent = 'Нюансы';
      if (text === 'Дополнительные задачи') h.textContent = 'Ещё практика';
    });
  }

  function addGame(title, html, setup) {
    const section = document.createElement('section');
    section.className = 'mini-game';
    section.innerHTML = `<h2>Миниигра: ${title}</h2>${html}`;
    document.querySelector('h1')?.after(section);
    setup(section);
  }

  function addDataDemos() {
    if (chapterIndex === 2) addGame('разложи данные',
      '<p>Нажимайте на элементы и смотрите, как индекс обращается к значению.</p><div class="data-stage"><button data-key="0">0</button><button data-key="1">1</button><button data-key="2">2</button><output>Выберите индекс</output><div class="data-array"><i>«чай»</i><i>«кофе»</i><i>«сок»</i></div></div>',
      root => root.querySelectorAll('button').forEach(btn => btn.onclick = () => {
        root.querySelector('output').textContent = `$drinks[${btn.dataset.key}] → ${root.querySelectorAll('i')[btn.dataset.key].textContent}`;
        root.querySelectorAll('i').forEach((el, i) => el.classList.toggle('active', i == btn.dataset.key));
      }));
    if (chapterIndex === 5) addGame('куда ведёт ссылка?',
      '<p>Выберите ссылку. Стрелка показывает объект, который она открывает.</p><div class="reference-stage"><button data-ref="name">$name</button><button data-ref="items">$items</button><div class="pointer-line">➜</div><output>Выберите ссылку</output><div class="reference-targets"><i data-target="name">«Аня»</i><i data-target="items">[ Perl, Ruby ]</i></div></div>',
      root => root.querySelectorAll('button').forEach(btn => btn.onclick = () => {
        root.querySelector('output').textContent = `${btn.textContent} → объект в памяти`;
        root.querySelectorAll('i').forEach(el => el.classList.toggle('active', el.dataset.target === btn.dataset.ref));
      }));
    if (chapterIndex === 6) addGame('собери путь',
      '<p>Нажимайте части выражения по порядку: хеш → массив → хеш → поле.</p><div class="path-game"><div class="path-pieces"><button>data</button><button>{group}</button><button>[2]</button><button>{name}</button></div><output>Начните с <code>$data</code></output></div>',
      root => { let step = 0; const expected = ['data','{group}','[2]','{name}']; root.querySelectorAll('button').forEach(btn => btn.onclick = () => { if (btn.textContent === expected[step]) { btn.disabled = true; step++; root.querySelector('output').innerHTML = step === 4 ? '<strong>$data{group}[2]{name}</strong> — готово!' : `Следующий шаг: ${expected[step]}`; } else root.querySelector('output').textContent = 'Подсказка: двигайтесь слева направо'; }); });
  }

  function addGenericGame() {
    if (chapterIndex < 0 || [2,5,6].includes(chapterIndex)) return;
    const questions = [
      ['Какой оператор сравнивает строки?', 'eq', ['==', 'eq', '=~']],
      ['Что включает строгую проверку переменных?', 'use strict', ['use warnings', 'use strict', 'use utf8']],
      ['Что кодирует текст в байты?', 'encode', ['decode', 'encode', 'length']]
    ];
    const q = questions[chapterIndex % questions.length];
    addGame('быстрая проверка', `<p>${q[0]}</p><div class="quiz-options">${q[2].map(x => `<button data-answer="${x}">${x}</button>`).join('')}</div><output>Выберите ответ</output>`, root => root.querySelectorAll('button').forEach(btn => btn.onclick = () => { const ok = btn.dataset.answer === q[1]; root.querySelector('output').textContent = ok ? '✓ Верно' : 'Попробуйте ещё раз'; root.classList.toggle('success', ok); }));
  }

  function init() {
    addToolbar();
    sectionTitleCleanup();
    addDataDemos();
    addGenericGame();
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init); else init();
})();
