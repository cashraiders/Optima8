import menu from './menu.json' with { type: 'json' };

const dayLength = 86_400_000;

export function dispatchAt(now = Date.now()) {
  const day = Math.floor(now / dayLength);
  const slot = ((day % menu.length) + menu.length) % menu.length;
  return {
    type: 'daily-dispatch',
    version: 1,
    validForSeconds: Math.max(1, Math.ceil(((day + 1) * dayLength - now) / 1000)),
    dispatch: { id: `blue-hour-${day}`, ...menu[slot] }
  };
}
