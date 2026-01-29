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


3. Configurar Usuário e Media
Vá em Administration → Users

Escolha o usuário que receberá os alertas (ex: Admin ou outro criado para WhatsApp).

Em Media, adicione:

Type: N8N

Send to: número de WhatsApp ou identificador que o N8N espera

Active: sim

Severity: escolha quais níveis de severidade vão disparar

4. Criar Ações de Notificação
Vá em Configuration → Actions → Trigger actions

Crie uma ação para Problema:

Nome: Enviar alerta via N8N

Condição: Trigger severity >= Warning (ou conforme sua necessidade)

Operações: enviar via media type N8N

Crie outra ação para Resolução:

Nome: Enviar resolução via N8N

Condição: Event acknowledged ou Trigger recovery

Operações: enviar via media type N8N (apontando para o script de resolução)

5. Configurar Workflow no N8N
No N8N você já tem os webhooks criados:

Problema → https://n8n.consultoriatechnet.online/webhook/4b187bce-ac2c-4df2-9062-990a3fbfbf42

Resolução → https://n8n.consultoriatechnet.online/webhook/dff09fbb-ed6f-410b-900d-f6eb395b5001

Cada webhook deve estar conectado a um nó de envio WhatsApp (via API do provedor que você usa, ex: Twilio, 360Dialog, etc).

6. Testar a Integração
Gere um trigger de teste no Zabbix (ex: desligar um serviço monitorado).

Verifique se o alerta chega no WhatsApp com a mensagem formatada:

❌ PROBLEMA: [evento]

✅ NORMALIZADO: [evento]



