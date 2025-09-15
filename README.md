# Docker with VNC ready environment

The command opens an SSH connection to the <host_name> host and creates two tunnels: one for VNC (5900) and one for the web server (8080), while automatically accepting the host key without requesting confirmation.
```bash
ssh -o StrictHostKeyChecking=no -L 5900:localhost:5900 -L 8080:localhost:8080 <host_name>
```

The command downloads the Docker xitren/lxde_vnc:ubuntu24.04 image from the registry and saves it locally.
```bash
docker pull xitren/lxde_vnc:ubuntu24.04 
```

The command launches an VNC container (based on an Lxde VNC image), opens SSH port 1222, VNC port 5900 and HTTP port 8080, mounts several volumes for home dir, and runs it interactively.
```bash
docker run --name vnc -it -e "ACCEPT_EULA=Y" --rm \
    -u $(id -u):$(id -g) -e USER=dev -e PASSWD=mypasswd -e RESOLUTION=1920x1080x24 \
    -p 5900:5900 -p 8080:80 -p 1222:22 \
    -e "PRIVACY_CONSENT=Y" \
    -v ~/:/home/dev\
    xitren/lxde_vnc:ubuntu24.04
```

These two are used to update the image build.
```bash
docker build -t xitren/lxde_vnc:ubuntu24.04 -f vnc_unitree.Dockerfile .
docker push xitren/lxde_vnc:ubuntu24.04 
```
