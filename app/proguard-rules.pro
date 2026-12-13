# kotlinx.serialization: mantiene i serializer generati per i DTO.
-keepattributes *Annotation*, InnerClasses, Signature, Exceptions
-keepclassmembers @kotlinx.serialization.Serializable class com.astroscout.** {
    *** Companion;
    kotlinx.serialization.KSerializer serializer(...);
}
-keep,includedescriptorclasses class com.astroscout.**$$serializer { *; }

# Retrofit: le interfacce di servizio sono usate via reflection (Proxy).
-keep,allowobfuscation interface com.astroscout.data.remote.api.** { *; }
-keep,allowobfuscation,allowshrinking class kotlin.coroutines.Continuation
-dontwarn retrofit2.**

# OkHttp / MapLibre
-dontwarn okhttp3.**
-dontwarn okio.**
-dontwarn org.maplibre.**

# --- Classi lette via reflection/serializzazione: tenute intere (costo trascurabile) ---------
# R8 in "full mode" (default da AGP 8) rimuove costruttori e firme generiche che kotlinx /
# Retrofit usano solo a runtime: un DTO "ottimizzato" darebbe errori solo nella build release.
-keep class com.astroscout.data.remote.dto.** { *; }
-keep class com.astroscout.data.sky.atlas.SkyAtlasManifest { *; }
-keep class com.astroscout.data.sky.atlas.SkyAtlasManifest$$serializer { *; }

# Tipi generici nei metodi Retrofit (List<NominatimPlace>, JsonElement): servono le firme.
-keep,allowobfuscation,allowshrinking class retrofit2.Response
-keep,allowobfuscation,allowshrinking interface retrofit2.Call
-keep,allowobfuscation,allowshrinking class kotlinx.serialization.json.JsonElement

# Enum salvati da Room come TEXT: il nome deve restare stabile tra versioni.
-keepclassmembers enum com.astroscout.domain.model.** { *; }

# Stack trace leggibili nei crash report (il mapping è in app/build/outputs/mapping/release/).
-keepattributes SourceFile, LineNumberTable
-renamesourcefileattribute SourceFile
