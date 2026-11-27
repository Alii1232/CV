// LW10 and LW12: interactive skill tracker with LocalStorage persistence
document.addEventListener('DOMContentLoaded', () => {
  const board = document.getElementById('skill-board');
  if (!board) return;
  const storageKey = 'ali-cv-skills-v1';
  const skills = [
    { name: 'Web development', xp: 50, status: 'In Progress' },
    { name: 'Python', xp: 40, status: 'In Progress' },
    { name: 'MATLAB', xp: 50, status: 'In Progress' },
    { name: 'Object-oriented programming', xp: 50, status: 'In Progress' },
    { name: 'Computer systems', xp: 40, status: 'In Progress' },
    { name: 'Electronics', xp: 40, status: 'In Progress' },
    { name: 'KiCad', xp: 30, status: 'Planned' },
    { name: 'AutoCAD', xp: 30, status: 'Planned' }
  ];
  try {
    const saved = JSON.parse(localStorage.getItem(storageKey) || '[]');
    saved.forEach(item => {
      const skill = skills.find(entry => entry.name === item.name);
      if (skill && ['Planned', 'In Progress', 'Completed'].includes(item.status)) skill.status = item.status;
    });
  } catch (error) { console.warn('Saved skill progress could not be read.', error); }

  function levelFor(xp) {
    if (xp >= 300) return { level: 4, rank: 'Professional', floor: 300, next: 300 };
    if (xp >= 150) return { level: 3, rank: 'Specialist', floor: 150, next: 300 };
    if (xp >= 50) return { level: 2, rank: 'Trainee', floor: 50, next: 150 };
    return { level: 1, rank: 'Beginner', floor: 0, next: 50 };
  }
  function saveProgress() {
    try { localStorage.setItem(storageKey, JSON.stringify(skills.map(({ name, status }) => ({ name, status })))); }
    catch (error) { console.warn('Skill progress could not be saved in this browser.', error); }
  }
  function updateSummary() {
    const completed = skills.filter(skill => skill.status === 'Completed');
    const xp = completed.reduce((total, skill) => total + skill.xp, 0);
    const level = levelFor(xp);
    const percent = Math.round(completed.length / skills.length * 100);
    const span = level.next === level.floor ? 100 : Math.max(0, Math.min(100, (xp - level.floor) / (level.next - level.floor) * 100));
    document.getElementById('xp-total').textContent = `${xp} XP`;
    document.getElementById('rank-label').textContent = `Level ${level.level} · ${level.rank}`;
    document.getElementById('skill-stats').textContent = `${completed.length} of ${skills.length} completed · ${percent}%`;
    document.getElementById('xp-progress').style.width = `${span}%`;
    const progress = document.querySelector('.xp-track');
    progress.setAttribute('aria-valuenow', String(Math.round(span)));
    document.getElementById('xp-next').textContent = level.next === level.floor ? 'Maximum level reached' : `${xp - level.floor} / ${level.next - level.floor} XP to next level`;
  }
  function renderBoard() {
    board.replaceChildren();
    ['Planned', 'In Progress', 'Completed'].forEach(status => {
      const column = document.createElement('section');
      column.className = 'skill-column';
      const heading = document.createElement('h3');
      heading.textContent = status;
      column.append(heading);
      skills.filter(skill => skill.status === status).forEach(skill => {
        const card = document.createElement('article');
        card.className = 'progress-skill-card';
        const title = document.createElement('h4');
        title.textContent = skill.name;
        const points = document.createElement('p');
        points.textContent = `${skill.xp} XP when completed`;
        const label = document.createElement('label');
        label.textContent = 'Status';
        const select = document.createElement('select');
        select.setAttribute('aria-label', `${skill.name} status`);
        ['Planned', 'In Progress', 'Completed'].forEach(optionText => {
          const option = document.createElement('option'); option.value = optionText; option.textContent = optionText;
          option.selected = optionText === skill.status; select.append(option);
        });
        select.addEventListener('change', () => { skill.status = select.value; saveProgress(); renderBoard(); updateSummary(); });
        label.append(select); card.append(title, points, label); column.append(card);
      });
      board.append(column);
    });
  }
  renderBoard(); updateSummary();
});

// LW11: contact form validation and processing
 document.addEventListener('DOMContentLoaded', () => {
  const form = document.getElementById('cv-contact-form');
  if (!form) return;
  const fields = [...form.querySelectorAll('input[required]')];
  const submit = document.getElementById('submitBtn');
  const clear = document.getElementById('clearBtn');
  const phone = document.getElementById('phone');
  const result = document.getElementById('form-result');
  const average = document.getElementById('average-result');
  const touched = new Set();
  const messages = {
   firstName: 'Use letters only.', lastName: 'Use letters only.',
   email: 'Enter a valid email.', phone: 'Use +370 6xx xxxxx.',
   address: 'Enter a city or address.', rating1: 'Choose 1 to 10.',
   rating2: 'Choose 1 to 10.', rating3: 'Choose 1 to 10.'
  };
  const validators = {
   firstName: v => /^[\p{L}\s'-]+$/u.test(v.trim()),
   lastName: v => /^[\p{L}\s'-]+$/u.test(v.trim()),
   email: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v.trim()),
   phone: v => /^\+370 6\d{2} \d{5}$/.test(v),
   address: v => v.trim().length > 0,
   rating1: v => Number.isInteger(Number(v)) && Number(v) >= 1 && Number(v) <= 10,
   rating2: v => Number.isInteger(Number(v)) && Number(v) >= 1 && Number(v) <= 10,
   rating3: v => Number.isInteger(Number(v)) && Number(v) >= 1 && Number(v) <= 10
  };
  function formatPhone() {
   let digits = phone.value.replace(/\D/g, '');
   if (digits.startsWith('370')) digits = digits.slice(3);
   else if (digits.startsWith('0')) digits = digits.slice(1);
   digits = digits.slice(0, 8);
   let formatted = '+370';
   if (digits.length) formatted += ' ' + digits.slice(0, 3);
   if (digits.length > 3) formatted += ' ' + digits.slice(3);
   phone.value = formatted;
  }
  function showError(field, valid) {
   field.classList.toggle('invalid', !valid);
   field.classList.toggle('valid', valid);
   let error = field.parentElement.querySelector('.field-error');
   if (!valid && touched.has(field.name)) {
    if (!error) { error = document.createElement('small'); error.className = 'field-error'; field.parentElement.append(error); }
    error.textContent = field.value.trim() ? (messages[field.name] || 'Check this field.') : 'This field is required.';
   } else if (error) error.remove();
  }
  function validate(field) {
   const valid = field.value.trim() !== '' && Boolean(validators[field.name]?.(field.value));
   if (touched.has(field.name)) showError(field, valid);
   return valid;
  }
  function updateButton() {
   submit.disabled = !fields.every(validate);
  }
  fields.forEach(field => {
   field.addEventListener('input', () => {
    touched.add(field.name);
    if (field === phone) formatPhone();
    updateButton();
   });
   field.addEventListener('blur', () => { touched.add(field.name); validate(field); updateButton(); });
  });
  form.addEventListener('submit', event => {
   event.preventDefault();
   fields.forEach(field => touched.add(field.name));
   updateButton();
   if (submit.disabled) return;
   const data = Object.fromEntries(fields.map(field => [field.name, field.value.trim()]));
   console.log(data);
   result.textContent = Object.entries(data).map(([key, value]) => `${key}: ${value}`).join('\n');
   const avg = (Number(data.rating1) + Number(data.rating2) + Number(data.rating3)) / 3;
   average.textContent = `${data.firstName} ${data.lastName}: ${avg.toFixed(2)} / 10`;
  });
  clear.addEventListener('click', () => {
   form.reset(); touched.clear();
   fields.forEach(field => { field.classList.remove('invalid', 'valid'); field.parentElement.querySelector('.field-error')?.remove(); });
   result.textContent = ''; average.textContent = ''; submit.disabled = true;
  });
  updateButton();
 });
