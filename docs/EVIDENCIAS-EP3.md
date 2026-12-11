# Evidencias — EKS, Istio, Kiali y CloudWatch

Repositorio: `jaimelunalarcon/DOYO101-005V`  
App: Tienda de Alimentos para Perritos (cuatro microservicios).

Checklist para capturas del Learner Lab. No inventar resultados. Las imágenes pueden guardarse en `docs/capturas/` (opcional) o adjuntarse en el informe.

## Clúster EKS con eksctl

- [ ] Archivo: `infra/eks/cluster.yaml` → `cluster.generated.yaml` con `LabRole`
- [ ] Comando: `./scripts/ep3-01-create-cluster.sh`
- [ ] **Captura:** `kubectl get nodes` con nodos Ready
- [ ] Confirmación: no se crearon roles IAM nuevos (solo LabRole)

## Istio + sidecars

- [ ] Namespace `tienda` con `istio-injection=enabled`
- [ ] **Captura:** `kubectl -n tienda get pods` con **2/2 Running**
- [ ] Workloads: `k8s/02-mysql.yaml` … `05-frontend.yaml`

## Kiali + Prometheus + tráfico

- [ ] Service `kiali` tipo LoadBalancer (`./scripts/ep3-05-install-istio.sh`)
- [ ] **Captura:** grafo del namespace `tienda` con tráfico real
- [ ] Tráfico: `./scripts/ep3-07-traffic.sh`
- [ ] Nota breve: rutas, latencias o errores observados

## CloudWatch Container Insights

- [ ] Addon / intento: `./scripts/ep3-06-cloudwatch.sh`
- [ ] **Captura:** métricas CPU/memoria
- [ ] **Captura o nota:** logs de contenedores
- [ ] Diferencia documentada en el README (malla vs infraestructura)

## Documentación y decisiones

- [ ] README: sección «EKS, Istio y CloudWatch»
- [ ] Tabla malla (Kiali) vs infraestructura (CloudWatch)
- [ ] Ejemplos de toma de decisiones técnicas en el README

## Limpieza del Lab

- [ ] `./scripts/ep3-99-cleanup.sh`
- [ ] **Captura:** clúster eliminado
- [ ] **Captura:** sin LB huérfanos relevantes

## Relación con CI/CD

El pipeline de GitHub Actions valida y despliega de forma simulada con Docker Compose. El runbook EKS es el camino de orquestación/observabilidad en el Lab y se limpia al terminar para controlar costos.
