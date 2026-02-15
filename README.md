# 🚗 Model Orchestrator - PHEV Mode for AI

**Analogía:** Como un auto híbrido (PHEV) que alterna inteligentemente entre gasolina y eléctrico, este sistema optimiza el uso de múltiples modelos de AI según complejidad de tarea y presupuesto disponible.

## 🎯 Objetivo

**Nunca quedarse sin tokens.** Maximizar eficiencia distribuyendo inteligentemente las tareas entre Claude, OpenAI y Gemini.

## 🧠 Modelos Disponibles

### Claude Sonnet 4.5 🏎️ (Gasolina Premium)
- **Costo:** $3/$15 per 1M tokens
- **Budget:** $20/mes
- **Usar para:** Arquitectura compleja, decisiones críticas, razonamiento profundo
- **Analogía:** Motor de gasolina para subidas empinadas

### OpenAI GPT-4o ⚡ (Gasolina Regular)
- **Costo:** $2.50/$10 per 1M tokens
- **Budget:** $20/mes
- **Usar para:** Code gen, image analysis, tareas multipropósito
- **Analogía:** Motor eficiente para carretera

### Gemini 2.5 Flash 💨 (Eléctrico)
- **Costo:** $0.075/$0.30 per 1M tokens (40x más barato!)
- **Budget:** Free tier / ilimitado prácticamente
- **Usar para:** Tareas simples, batch processing, contenido
- **Analogía:** Motor eléctrico para ciudad - casi gratis

## 🔄 Routing Inteligente

### Task Types

**Simple** → Gemini Flash
- Summaries, translations
- Simple Q&A
- Batch descriptions
- Content generation

**Medium** → OpenAI GPT-4o (switch to Gemini if >70% budget)
- Code generation
- Analysis
- Research

**Complex** → Claude Sonnet (switch to Gemini Pro if >85% budget)
- Architecture design
- Critical decisions
- Complex reasoning

**Creative** → Gemini Flash
- Brainstorming
- Ideation
- Content creation

## 📊 Budget Health Monitoring

Sistema trackea en Convex DB:
- Tokens usados por modelo
- Costo estimado en tiempo real
- Porcentaje de budget consumido
- Recomendaciones de switching

**Alerts:**
- 70% budget → "Prefer Gemini for simple tasks"
- 85% budget → "Gemini only except critical"
- 95% budget → "Emergency mode - minimal usage"

## 🚀 Usage

### Automatic (recomendado)
```bash
# El sistema elige automáticamente el modelo óptimo
./ask.sh "Summarize this article..." simple
./ask.sh "Design architecture for X" complex
```

### Manual Override
```bash
# Forzar modelo específico
./ask.sh "prompt" auto gemini-flash
./ask.sh "prompt" auto claude-sonnet
```

### Check Budget Health
```bash
node check-health.mjs
# Output:
# Claude: 45% used ($9/$20) - Healthy ✅
# OpenAI: 32% used ($6.40/$20) - Healthy ✅  
# Gemini: ~0% used - Unlimited 💚
# Recommendation: Normal operation
```

## 💰 Ahorro Estimado

**Sin orchestrator:**
- Todo en Claude: 10M tokens/mes = $30-150

**Con orchestrator (60% en Gemini):**
- 6M tokens Gemini: ~$0.45-1.80
- 4M tokens Claude: ~$12-60
- **Ahorro: $17-90/mes** (50-60% reducción)

## 🎯 Reglas PHEV

1. **Nunca agotar completamente ningún servicio**
2. **Siempre tener al menos 15% de reserva en cada uno**
3. **Gemini como "eléctrico" default para ciudad (tareas simples)**
4. **Claude como "gasolina premium" solo para subidas (tareas críticas)**
5. **OpenAI como "gasolina regular" para carretera (balance)**

## 📈 Tracking en Convex DB

Cada llamada registra:
- Modelo usado
- Task type
- Input/output tokens
- Costo estimado
- Timestamp

Queries disponibles:
- `getMonthlyUsage()` - Resumen del mes
- `getBudgetHealth()` - Estado de budgets
- `getRecommendation()` - Qué modelo usar ahora

---

**Creado:** Feb 14, 2026  
**Inspiración:** Auto PHEV - nunca se queda sin "combustible" 🚗⚡  
**Owner:** Pantera 🐆
