<template>
  <component
    :is="tag"
    :to="to"
    class="px-4 py-2 rounded-lg font-medium transition cursor-pointer"
    :class="variantClasses"
    @click="handleClick"
  >
    <!-- le slot est une zone de contenu personalisable, possibilité de mettre du HTML ou encore un composant -->
    <slot />
  </component>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { RouterLink } from 'vue-router'

const props = defineProps({
  to: String,
  variant: {
    type: String,
    default: "primary"
  }
})

const emit = defineEmits(['click'])

const tag = computed(() => (props.to ? RouterLink : 'button'))

const variantClasses = computed(() => {
  switch (props.variant) {
    case 'secondary':
      return 'bg-gray-200 text-gray-800 hover:bg-gray-300'
    case 'danger':
      return 'bg-red-500 text-white hover:bg-red-600'
    default:
      return 'btn-primary'
  }
})

function handleClick(event: Event) {
  if (!props.to) {
    emit('click', event)
  }
}
</script>

<style scoped>

.btn-primary {
  background-color: var(--color-primary-blue);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 0.25rem;
}
</style>
