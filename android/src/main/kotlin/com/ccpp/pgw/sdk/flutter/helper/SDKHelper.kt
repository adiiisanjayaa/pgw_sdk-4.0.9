package com.ccpp.pgw.sdk.flutter.helper

import com.fasterxml.jackson.databind.ObjectMapper
import com.fasterxml.jackson.databind.PropertyNamingStrategy
import com.fasterxml.jackson.databind.SerializationFeature
import com.fasterxml.jackson.databind.cfg.MapperConfig
import com.fasterxml.jackson.databind.introspect.AnnotatedField
import com.fasterxml.jackson.databind.introspect.AnnotatedMethod

internal class SDKHelper {

    internal class CustomPropertyNamingStrategy : PropertyNamingStrategy() {

        override fun nameForField(config: MapperConfig<*>?, field: AnnotatedField, defaultName: String): String = convert(defaultName)

        override fun nameForGetterMethod(config: MapperConfig<*>?, method: AnnotatedMethod, defaultName: String): String = convert(defaultName)

        override fun nameForSetterMethod(config: MapperConfig<*>?, method: AnnotatedMethod, defaultName: String): String = convert(defaultName)

        private fun convert(input: String): String {

            return when {
                input.lowercase() == com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_FX_RATE_ID_IDENTICAL.lowercase() -> com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_FX_RATE_ID_IDENTICAL
                input.lowercase() == com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_FX_RATES.lowercase() -> com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_FX_RATES
                input.lowercase() == com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_QR_DATA.lowercase() -> com.ccpp.pgw.sdk.android.model.Constants.JSON_NAME_QR_DATA
                else -> input
            }
        }
    }

    companion object {

        fun toJson(`object`: Any?): String = try {

            ObjectMapper().apply {
                this.configure(SerializationFeature.FAIL_ON_EMPTY_BEANS, false)
                this.propertyNamingStrategy = CustomPropertyNamingStrategy()
            }.writerWithDefaultPrettyPrinter().writeValueAsString(`object`)
        } catch (e: Exception) {

            e.printStackTrace()

            "{}"
        }
    }
}