#!/bin/bash

NS="${NS:?Namespace NS is not set}"

kubectl -n "$NS" set resources deploy/appcatalog                 --containers=appcatalog                 --requests=cpu=20m
kubectl -n "$NS" set resources deploy/cinder-api                 --containers=cinder-api                 --requests=cpu=50m
kubectl -n "$NS" set resources deploy/cinder-scheduler           --containers=cinder-scheduler           --requests=cpu=20m
kubectl -n "$NS" set resources deploy/designate-api              --containers=designate-api              --requests=cpu=20m
kubectl -n "$NS" set resources deploy/designate-central          --containers=designate-central          --requests=cpu=20m
kubectl -n "$NS" set resources deploy/glance-api                 --containers=glance-api                 --requests=cpu=50m
kubectl -n "$NS" set resources deploy/heat-cfn                   --containers=heat-cfn                   --requests=cpu=20m
kubectl -n "$NS" set resources deploy/heat-engine                --containers=heat-engine                --requests=cpu=20m
kubectl -n "$NS" set resources deploy/horizon                    --containers=horizon                    --requests=cpu=20m
kubectl -n "$NS" set resources deploy/masakari-api               --containers=masakari-api               --requests=cpu=20m
kubectl -n "$NS" set resources deploy/masakari-engine            --containers=masakari-engine            --requests=cpu=20m
kubectl -n "$NS" set resources deploy/memcached                  --containers=memcached                  --requests=cpu=20m
kubectl -n "$NS" set resources deploy/mysql                      --containers=mysql                      --requests=cpu=281m
kubectl -n "$NS" set resources deploy/neutron-server             --containers=neutron-server             --requests=cpu=50m
kubectl -n "$NS" set resources deploy/nova-api-metadata          --containers=nova-api-metadata          --requests=cpu=50m
kubectl -n "$NS" set resources deploy/nova-api-osapi             --containers=nova-api-osapi             --requests=cpu=50m
kubectl -n "$NS" set resources deploy/nova-conductor             --containers=nova-conductor             --requests=cpu=200m
kubectl -n "$NS" set resources deploy/nova-scheduler             --containers=nova-scheduler             --requests=cpu=100m
kubectl -n "$NS" set resources deploy/octavia-api                --containers=octavia-api                --requests=cpu=20m
kubectl -n "$NS" set resources deploy/openstackexporter          --containers=openstackexporter          --requests=cpu=20m
kubectl -n "$NS" set resources deploy/ovn-ovsdb-relay            --containers=ovn-ovsdb-relay            --requests=cpu=100m
kubectl -n "$NS" set resources deploy/placement-api              --containers=placement-api              --requests=cpu=50m
kubectl -n "$NS" set resources deploy/prometheus                 --containers=prometheus                 --requests=cpu=20m
kubectl -n "$NS" set resources deploy/prometheusopenstack-server --containers=prometheusopenstack-server --requests=cpu=50m
kubectl -n "$NS" set resources deploy/rabbitmq                   --containers=rabbitmq                   --requests=cpu=70m
kubectl -n "$NS" set resources deploy/resmgr                     --containers=resmgr                     --requests=cpu=500m
kubectl -n "$NS" set resources deploy/watcher-decision-engine    --containers=watcher-decision-engine    --requests=cpu=20m

kubectl -n "$NS" set resources statefulset/ovn-ovsdb-nb          --containers=ovn-ovsdb-nb               --requests=cpu=100m
kubectl -n "$NS" set resources statefulset/ovn-ovsdb-sb          --containers=ovn-ovsdb-sb               --requests=cpu=100m

