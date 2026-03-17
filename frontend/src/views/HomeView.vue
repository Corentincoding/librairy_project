<template>
  <div class="min-h-screen flex flex-col">
    <div class="flex-1 flex justify-center items-center px-4">
      <h1>Homepage</h1>
      <br>
      <div>
        <p v-if= "user?.role === 'admin'"> Bonjour admin</p>
        <p v-else>bonjour user</p>
        </div>
        <br>
        <div>
          <p v-if="authStore.isAuthenticated">user connecté</p>
          <p v-else=>user non connecté</p>
        </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useAuthStore } from '../stores/AuthStore';
const authStore = useAuthStore()
const user = authStore.user
console.log("user value", user);

</script>
