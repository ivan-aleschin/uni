const slides = Array.from(document.querySelectorAll('.slide'));
const previous = document.querySelector('#prev');
const next = document.querySelector('#next');
const fullscreen = document.querySelector('#fullscreen');
const page = document.querySelector('#page');
let current = 0;

slides.forEach((slide, index) => {
  const number = document.createElement('span');
  number.className = 'folio';
  number.setAttribute('aria-hidden', 'true');
  number.textContent = String(index + 1).padStart(2, '0');
  slide.append(number);
});

function show(index) {
  slides[current].classList.remove('current');
  current = Math.min(Math.max(index, 0), slides.length - 1);
  slides[current].classList.add('current');
  page.value = `${current + 1} / ${slides.length}`;
  previous.disabled = current === 0;
  next.disabled = current === slides.length - 1;
}

function fromHash() {
  show(slides.findIndex(slide => `#${slide.id}` === location.hash));
}

function go(index) {
  show(index);
  history.replaceState(null, '', `#${slides[current].id}`);
}

async function toggleFullscreen() {
  try {
    if (document.fullscreenElement) {
      await document.exitFullscreen();
    } else {
      await document.documentElement.requestFullscreen();
    }
  } catch (error) {
    console.info('Полноэкранный режим недоступен', error);
  }
}

previous.addEventListener('click', () => go(current - 1));
next.addEventListener('click', () => go(current + 1));
fullscreen.disabled = !document.fullscreenEnabled;
fullscreen.addEventListener('click', toggleFullscreen);
window.addEventListener('hashchange', fromHash);
window.addEventListener('keydown', event => {
  if (event.altKey || event.ctrlKey || event.metaKey) return;
  if (event.key === ' ' && event.target instanceof Element && event.target.closest('button, a')) return;

  switch (event.key) {
    case 'ArrowRight': case 'PageDown': case ' ': go(current + 1); break;
    case 'ArrowLeft': case 'PageUp': go(current - 1); break;
    case 'Home': go(0); break;
    case 'End': go(slides.length - 1); break;
    case 'f': case 'F': case 'а': case 'А': toggleFullscreen(); break;
    default: return;
  }
  event.preventDefault();
});

fromHash();
document.body.classList.add('ready');
