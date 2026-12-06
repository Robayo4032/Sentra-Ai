<p align="center"><img src="sentra_logo.png" width="120"></p>
# 🤖 Sentra AI

Asistente de voz local para Windows, hecho en Python. Funciona con [Ollama](https://ollama.com), así que tus conversaciones no salen de tu PC. Se activa diciendo su nombre, entiende voz con Whisper, responde hablando y puede manejar el PC (abrir apps, volumen, clima, notas, temporizadores...).

Se puede controlar desde el móvil con [PhoneBox](https://github.com/ersinkoc/phonebox).

## 🚀 Características

- Interfaz HUD en el navegador.
- Escucha por voz: di «Sentra» y tu orden.
- Más de 20 herramientas: hora, clima, volumen, abrir apps y webs, notas, tareas, capturas, Git, presentaciones...
- Las acciones peligrosas (apagar, `git push`) piden confirmación en el PC.
- Acceso desde el móvil con clave propia que no puede confirmar acciones peligrosas.

## 🛠️ Instalación

1. Instala [Python 3.10+](https://www.python.org) y [Ollama](https://ollama.com).
2. Descarga el modelo:
   ```
   ollama pull llama3.1
   ```
3. Clona el repositorio e instala las dependencias:
   ```
   git clone https://github.com/Robayo4032/Sentra-Ai.git
   cd Sentra-Ai
   pip install -r requirements.txt
   ```
4. (Opcional) Crea `config.json`:
   ```json
   {"puerto": 8777, "lan": true, "escucha_al_inicio": true}
   ```
   | Opción | Qué hace |
   |---|---|
   | `puerto` | Puerto del servidor local (por defecto 8765; cámbialo si PhoneBox lo ocupa). |
   | `lan` | `true` permite entrar desde el móvil por la red local. |
   | `escucha_al_inicio` | `true` activa el micrófono al arrancar. |
   | `modelo` | Modelo de Ollama (por defecto `llama3.1`). |
   | `whisper` | Tamaño de Whisper: `base` (ligero) o `small`. |

## ▶️ Uso

Doble clic en `iniciar_sentra.bat`, o:

```
python sentra_ai.py
```

La primera vez que escuches, Whisper descarga su modelo (unos 460 MB con `small`).

## 📱 Con PhoneBox

1. Con `lan` en `true`, al arrancar Sentra crea `token_movil.txt`.
2. En PhoneBox ve a **Atajos → Nuevo acceso directo**, elige «Ejecutar un programa, archivo o dirección» y pon la ruta completa de `escuchar.bat`.
3. El botón hace que el micrófono del PC escuche una vez.

## 🔒 Seguridad

- Nunca subas `token_movil.txt`, `config.json` ni `memoria.json`; el `.gitignore` ya los excluye.
- La clave del móvil solo permite preguntar y ver el estado.
- Usa `lan: true` solo en redes de confianza.

## 📂 Estructura

- `sentra_ai.py`: cerebro, voz y servidor local.
- `sentra_ai_gui.py`: versión con interfaz de escritorio (tkinter).
- `voz_sentra_ai.py`: voz de salida (opcional; si falla, usa la de Windows).
- `iniciar_sentra.bat` y `escuchar.bat`: accesos rápidos.

---

Desarrollado por Derek.
