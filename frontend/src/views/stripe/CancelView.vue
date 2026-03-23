<template>
  <div>
    <h1>Paiement annulé ❌</h1>
    <p>Vous pouvez réessayer.</p>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue';
import api from '../../api';
import { useRoute } from 'vue-router'

const route = useRoute()
const sessionId = route.query.session_id
console.log(sessionId);


onMounted(async () => {
  const response = await api.post("/orders/cancel",
    {session_id: sessionId}
  )
  return response

})

</script>
