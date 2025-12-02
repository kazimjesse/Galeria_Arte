<template>
  <v-row>
    <v-col cols="6">
      <v-text-field
        v-model="localValue.tecnica"
        label="Técnica"
        variant="outlined"
        base-color="primary"
        bg-color="white"
        clearable
      />
    </v-col>
    <v-col cols="6">
      <v-text-field
        v-model="localValue.color"
        label="Color"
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

const localValue = reactive({
  tecnica: props.modelValue?.tecnica || "",
  color: props.modelValue?.color || "",
});

watch(
  localValue,
  (val) => {
    emit("update:modelValue", { ...val });
  },
  { deep: true }
);
</script>
