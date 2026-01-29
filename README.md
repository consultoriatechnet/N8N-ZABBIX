# N8N-ZABBIX
SCRIPT DESENVOLVIDO PARA INTEGRAÇÃO DOS ALERTAS DO ZABBIX VIA N8N


cd /usr/lib/zabbix/alertscripts/

# Criar script de PROBLEMA
nano n8n_webhook.sh

# Cole o conteudo que esta no arquivo n8n_webhook.sh

* Altere a URL do N8N dentro do arquivo para a sua url de Webhook

# De permissão para o arquivo criado
chmod +x n8n_webhook.sh

# Criar script de PROBLEMA
nano n8n_webhook_r.sh

# Cole o conteudo que esta no arquivo n8n_webhook.sh

* Altere a URL do N8N dentro do arquivo para a sua url de Webhook

# De permissão para o arquivo criado
chmod +x n8n_webhookr.sh

# No Zabbix, vá em Administration → Media types → Import e importe o arquivo N8N.yaml
importe o arquivo N8N.yaml



