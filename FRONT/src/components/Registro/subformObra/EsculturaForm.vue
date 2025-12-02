<template>
  <v-row>
    <v-col cols="6">
      <v-text-field
        v-model.number="localValue.altura"
        label="Altura"
        type="number"
        variant="outlined"
        base-color="primary"
        bg-color="white"
        clearable
      />
    </v-col>
    <v-col cols="6">
      <v-text-field
        v-model.number="localValue.peso"
        label="Peso"
        type="number"
        variant="outlined"
        base-color="primary"
        bg-color="white"
        clearable
      />
    </v-col>
  </v-row>
</template>

<script setup>
import { reactive, watch } from "vue";
import { defineProps, defineEmits } from "vue";

const props = defineProps({ modelValue: Object });
const emit = defineEmits(["update:modelValue"]);

// Initialize local reactive object
const localValue = reactive({
  altura: props.modelValue?.altura || 0,
  peso: props.modelValue?.peso || 0,
});

// Watch and emit
watch(
  localValue,
  (val) => {
    emit("update:modelValue", { ...val });
  },
  { deep: true }
);
</script>
