<template>
  <v-text-field
    v-model="localValue"
    label="Comentario"
    variant="outlined"
    base-color="primary"
    bg-color="white"
    clearable
  />
</template>

<script setup>
import { ref, watch } from "vue";
import { defineProps, defineEmits } from "vue";

const props = defineProps({ modelValue: String });
const emit = defineEmits(["update:modelValue"]);

const localValue = ref(props.modelValue || "");

watch(localValue, (val) => {
  emit("update:modelValue", val);
});
</script>
