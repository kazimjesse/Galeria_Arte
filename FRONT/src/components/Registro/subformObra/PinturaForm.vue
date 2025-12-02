<template>
  <v-text-field
    v-model="localValue"
    label="Soporte"
    variant="outlined"
    base-color="primary"
    bg-color="white"
    clearable
  />
</template>

<script setup>
import { ref, watch } from "vue";
import { defineProps, defineEmits } from "vue";

const props = defineProps({ modelValue: [String, Object] });
const emit = defineEmits(["update:modelValue"]);

// Inicializa como cadena vacía si no es string
const initialValue =
  typeof props.modelValue === "string" ? props.modelValue : "";
const localValue = ref(initialValue);

// Emitir cambios de modelo
watch(localValue, (val) => {
  emit("update:modelValue", val);
});
</script>
