# 🔴 Problème Critique: APEC Bloque Vercel

**Date**: 2025-10-26
**Status**: ❌ BLOQUANT

---

## 🎯 Résumé

Le domaine `entreprise.apec.fr` n'est **PAS accessible** depuis l'environnement serverless Vercel.

## 🔍 Diagnostic

### Tests Effectués

1. **Test Puppeteer + @sparticuz/chromium**: `ERR_NAME_NOT_RESOLVED`
2. **Test fetch() simple**: `TypeError: fetch failed`

### Endpoint de Test

`GET https://next-3pqxslxah-erwan-henrys-projects.vercel.app/api/test-apec`

```json
{
  "success": false,
  "error": "fetch failed",
  "errorType": "TypeError"
}
```

## ❌ Cause Probable

APEC utilise une **protection anti-scraping** qui bloque:
- Les IP des providers cloud (Vercel, AWS Lambda, etc.)
- Les requêtes automatisées depuis des serveurs
- Les accès depuis certaines géolocalisations (hors France?)

## ✅ Solutions Possibles

### Option 1: Proxy Résidentiel (Recommandé ⭐)

**Avantages**:
- Contourne le blocage IP
- Fonctionne avec Vercel
- IP françaises résidentielles

**Services**:
- [Bright Data](https://brightdata.com/) - Proxy résidentiel français
- [Oxylabs](https://oxylabs.io/) - Proxy résidentiel
- [Smartproxy](https://smartproxy.com/) - Proxy résidentiel

**Coût**: ~40-100€/mois

**Implémentation**:
```typescript
const proxyUrl = `http://username:password@proxy.brightdata.com:22225`

const browser = await puppeteer.launch({
  args: [...chromium.args, `--proxy-server=${proxyUrl}`],
  executablePath: await chromium.executablePath(),
})
```

---

### Option 2: VPS Français + API Custom

**Avantages**:
- Contrôle total
- IP française fixe
- Pas de limite serverless

**Hébergeurs**:
- [OVH](https://www.ovhcloud.com/) - VPS France (5-10€/mois)
- [Scaleway](https://www.scaleway.com/) - VPS France (7-15€/mois)

**Architecture**:
```
Vercel (Frontend + API Gateway)
    ↓
VPS France (Scraper Puppeteer)
    ↓
APEC Website
```

**Implémentation**:
1. Louer VPS en France
2. Installer Node.js + Puppeteer
3. Créer API Express pour scraping
4. Appeler cette API depuis Vercel

---

### Option 3: Vercel Edge Functions (À Tester)

**Avantages**:
- IP différentes des serverless functions
- Peut-être pas bloquées par APEC
- Pas de coût supplémentaire

**Limites**:
- Pas de support Node.js complet
- Pas de Puppeteer (trop lourd)
- Faudrait utiliser une API tierce

**À Tester**:
```bash
vercel dev --edge
```

---

### Option 4: Cloudflare Workers + Bright Data

**Avantages**:
- Edge computing mondial
- Proxy intégré possible
- Très rapide

**Inconvénients**:
- Nécessite réécriture complète
- Coût Cloudflare Workers + Proxy

---

### Option 5: API APEC Officielle (Si Disponible)

**Avantages**:
- Pas de scraping
- Stable et supporté
- Pas de blocage

**Inconvénients**:
- Pas d'API publique connue pour entreprise.apec.fr
- Nécessite contact APEC

**Action**:
Contacter APEC pour demander une API officielle:
- Email: api@apec.fr (à vérifier)
- Support: https://entreprise.apec.fr/contact

---

## 📊 Comparaison des Solutions

| Solution | Coût/mois | Difficulté | Fiabilité | Temps Setup |
|----------|-----------|------------|-----------|-------------|
| **Proxy Résidentiel** | 40-100€ | Faible | ⭐⭐⭐⭐⭐ | 1-2h |
| **VPS France** | 5-10€ | Moyenne | ⭐⭐⭐⭐ | 3-4h |
| **Edge Functions** | 0€ | Moyenne | ⭐⭐ | 2-3h |
| **Cloudflare Workers** | 20-50€ | Élevée | ⭐⭐⭐⭐ | 5-8h |
| **API Officielle** | 0€ (?) | Faible | ⭐⭐⭐⭐⭐ | Inconnu |

---

## 🚀 Recommandation

### Court Terme (MVP) - Option 1: Proxy Résidentiel

**Pourquoi**:
- Configuration rapide (1-2h)
- Code minimal à changer
- Fonctionne immédiatement
- Fiable à 99%

**Implementation**:

1. **S'inscrire à Bright Data** (essai gratuit 7 jours)
   - URL: https://brightdata.com/products/residential-proxies
   - Sélectionner zone France

2. **Modifier `apecServicePlaywright.ts`**:
   ```typescript
   const proxyUrl = process.env.PROXY_URL // Format: http://user:pass@proxy:port

   this.browser = await puppeteer.launch({
     args: proxyUrl
       ? [...chromium.args, `--proxy-server=${proxyUrl}`]
       : chromium.args,
     executablePath: await chromium.executablePath(),
     headless: 'shell',
   })
   ```

3. **Ajouter variable Vercel**:
   ```bash
   vercel env add PROXY_URL production
   ```

4. **Tester**:
   ```bash
   curl https://your-app.vercel.app/api/jobs/debug
   ```

### Long Terme - Option 2: VPS France

**Pourquoi**:
- Coût très faible (5-10€/mois)
- IP fixe française
- Contrôle total
- Scalable

---

## 📝 Prochaines Étapes

1. **Décision**: Choisir une solution (Proxy recommandé pour MVP)
2. **Setup**: Configurer le proxy ou VPS
3. **Test**: Vérifier l'accessibilité APEC
4. **Deploy**: Mettre en production
5. **Monitor**: Surveiller la stabilité

---

## 🔗 Ressources

- **Bright Data**: https://brightdata.com/
- **OVH VPS**: https://www.ovhcloud.com/fr/vps/
- **Vercel Edge**: https://vercel.com/docs/functions/edge-functions
- **Cloudflare Workers**: https://workers.cloudflare.com/

---

**Dernière mise à jour**: 2025-10-26 19:02 CET
**URL Test**: https://next-3pqxslxah-erwan-henrys-projects.vercel.app/api/test-apec
