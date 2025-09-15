docker build -t xitren/lxde_vnc_arm:ubuntu22.04 -f vnc_arm_ubuntu_22_04.Dockerfile .
docker push xitren/lxde_vnc_arm:ubuntu22.04
docker build -t xitren/lxde_vnc_arm:ubuntu24.04 -f vnc_arm_ubuntu_24_04.Dockerfile .
docker push xitren/lxde_vnc_arm:ubuntu24.04
docker build -t xitren/lxde_vnc_amd:ubuntu22.04 -f vnc_arm_ubuntu_22_04.Dockerfile .
docker push xitren/lxde_vnc_amd:ubuntu22.04
docker build -t xitren/lxde_vnc_amd:ubuntu24.04 -f vnc_arm_ubuntu_24_04.Dockerfile .
docker push xitren/lxde_vnc_amd:ubuntu24.04
