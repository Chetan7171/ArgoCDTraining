sudo su -
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
az --version
az login
curl -LO https://dl.k8s.io/release/v1.32.9/bin/linux/amd64/kubectl
chmod +x kubectl
mv kubectl /usr/bin/
az aks get-credentials --resource-group Chetan --name Chetan --overwrite-existing
k get nodes
kubectl get nodes
su -
sudo su
sudo su
sudo - su
root@c175-9-1:~# sudo - su
sudo su -
kubectl get nodes
clear
kubectl get ns 
kubectl get deploy -A
kubectl get statefulset -A
kubectl get secerts -A
kubectl get secrets -A
mkdir k8
cd k8
nano firstapp.yaml
clear
vi firstapp.yaml
clear
nano firstapp.yaml
clear
kubectl create -f firstapp.yaml
kubectl get all
nano firstapp.yaml
clear
kubectl get all
nano firstapp.yaml
cd k8/
nano firstapp.yaml
kubectl appli -f firstapp.yaml 
kubectl apply -f firstapp.yaml 
kubectl get all
curl 48.223.231.199
cd k8
clear
kubectl get all
kubectl delete -f firstapp.yaml
kubectl get all
kubectl apply -f firstapp.yaml
kubectl get all
kubectl scale deploy webdeployment --replicas=5
kubectl get all
kubectl scale deploy webdeployment --replicas=2
kubectl get all
kubectl autoscale deployment webdeployment --min=2 --max=10 --cpu-percent=80
kubectl get hpa
kubetcl get all
kubectl get all
kubectl set image deployment webdeployment nginxcontainer=nginx:1.28
kubectl rollout undo deployment webdeployment
kubectl rollout history deployment webdeployment
kubectl delete -f firstapp.yaml
nano blue.yaml
nano service.yaml
clear
kubectl apply -f service.yaml
kubectl get svc
kubectl get all
curl 4.255.53.210
nano green.yaml
clear
nano service.yaml
kubectl apply -f service.yaml
kubectl apply -f green.yaml
kubectl get all
kubectl apply -f blue.yaml
kubectl get all
kubectl delete hpa webdeployment
kubectl get all
kubectl get nodes
cd k8
nano cronjob.yaml
kubectl apply -f cronjob.yaml
kubectl get cj
kubectl get job
kubectl get po
kubectl get po -w
clear
kubectl run testpod -it --image bash -- bash
clear
cd k8
nano env.yaml
kubectl apply -f env.yaml
kubectl exec environment -- env
nano configmap.yaml 
kubectl apply -f configmap.yaml
kubectl get cm
nano configmappod.yaml
kubectl apply -f configmappod.yaml
kubectl exec configmappod -- env
nano redis-config
kubectl create configmap redis --from-file=redis-config
nano redis.yaml
kubectl apply -f redis.yaml 
nano redis.yaml
nano rediss.yaml
kubectl apply -f rediss.yaml 
nano redis.yaml
rm rf redis.yaml 
rm -rf redis.yaml 
nano redis.yaml
kubectl apply -f redis.yaml 
kubectl exec -it redis -- bash
kubectl exec -it redis -- redis-cli
clear
nano multi.yaml
kubectl apply -f multi.yaml
kubectl get po
nano secret.yaml
kubectl apply -f secret.yaml
curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3
chmod +x get_helm.sh
./get_helm.sh
hel version
helm version
clear
apt install tree
helm create training
tree training
cd training/
nano values.yaml 
helm install webapp --dry-run --debug .
tree
nano charts/
ls -ltr
vi Chart.yaml
helm install webapp .
kubectl get all
helm list
nano values.yaml 
clear
kubectl create ns argo
kubectl apply -n argo -f https://github.com/argoproj/argo-workflows/releases/download/v3.7.3/install.yaml
kubectl get all -n argo
kubectl delete deployment argo-server -n argo
cat <<EOF | kubectl apply -f -

apiVersion: apps/v1

kind: Deployment

metadata:

  name: argo-server

  namespace: argo

spec:

  replicas: 1

  selector:

    matchLabels:

      app: argo-server

  template:

    metadata:

      labels:

        app: argo-server

    spec:

      serviceAccountName: argo-server

      containers:

      - name: argo-server

        image: quay.io/argoproj/argocli:v3.7.3

        args:

        - server

        - --auth-mode=server

        - --secure=false

        ports:

        - containerPort: 2746

          name: web

        readinessProbe:

          httpGet:

            path: /

            port: 2746

            scheme: HTTP

          initialDelaySeconds: 10

          periodSeconds: 10

        env:

        - name: IN_CLUSTER

          value: "true"

        - name: ARGO_NAMESPACE

          valueFrom:

            fieldRef:

              fieldPath: metadata.namespace

EOF

kubectl get all -n argo
kubectl get po
kubectl delete svc argo-server -n argo
cat <<EOF | kubectl apply -f -

apiVersion: v1

kind: Service

metadata:

  name: argo-server

  namespace: argo

spec:

  type: LoadBalancer

  ports:

  - name: web

    port: 2746

    targetPort: 2746

    protocol: TCP

  selector:

    app: argo-server

EOF

kubectl get all
kubectl get all -n argo
nano rediss.yaml
clear
cd argo
ls
kubectl get all -n argo
kubectl delete svc -n argo-server
kubectl delete service argo-server -n argo
cat <<EOF | kubectl apply -f -

apiVersion: v1

kind: Service

metadata:

  name: argo-server

  namespace: argo

spec:

  type: LoadBalancer

  ports:

    - name: web

      port: 80

      targetPort: 80    # updated target port

      protocol: TCP

  selector:

    app: argo-server

EOF

kubectl get all -n argo
kubectl delete service argo-server -n argo
cat <<EOF | kubectl apply -f -

apiVersion: v1

kind: Service

metadata:

  name: argo-server

  namespace: argo

spec:

  type: LoadBalancer

  ports:

  - name: web

    port: 80

    targetPort: 2746

    protocol: TCP

  selector:

    app: argo-server

EOF

kubectl get all -n argo
kubectl get po
kubectl get all -n argo
kubectl get svc -n argo
cat <<EOF | kubectl apply -f -

apiVersion: v1

kind: Service

metadata:

  name: argo-server

  namespace: argo

spec:

  type: LoadBalancer

  ports:

  - name: web

    port: 80

    targetPort: 2746

    protocol: TCP

  selector:

    app: argo-server


nano argo-webapp.yaml
argo submit argo-webapp.yaml -n argo --watch
kubectl get all -n argo
argo logs deploy-nginxwmrzd -n argo
argo logs deploy-nginxkjb58 -n argo
ls
cd k8
ls
cd training/
ls
cd ..
cd snap
ls
ls -ltr
cd
ls -ltr
git init
git add .
git commit -m "first commit"
git remote add origin git@github.com:Chetan7171/ArgoCDTraining.git
ssh-keygen -t rsa
cat /root/.ssh/id_rsa.pub
git push -u origin main
git branch
git branch -M main
git push -u origin main
ssh -T git@github.com
git push -u origin main
clear
git push -u origin main
