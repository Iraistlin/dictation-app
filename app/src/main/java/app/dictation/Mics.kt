package app.dictation

import android.content.Context
import android.media.AudioDeviceInfo
import android.media.AudioManager

/**
 * Which microphones the phone has right now, and how to switch to one.
 *
 * The phone's own mic and wired or USB headsets work with a plain recording.
 * A Bluetooth headset's mic is different: Android only turns it on for calls,
 * so the app has to make it the "communication device" first, or the
 * recording quietly comes from the phone instead.
 */
object Mics {

    enum class Kind { PHONE, WIRED, USB, BLUETOOTH }

    /** One mic the user can pick. [id] is stable enough to save as a preference. */
    data class Mic(val id: String, val label: String, val kind: Kind)

    const val AUTO = "auto"
    const val PHONE = "phone"

    private val bluetoothTypes = setOf(
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO,
        AudioDeviceInfo.TYPE_BLE_HEADSET,
    )

    fun kindOf(type: Int): Kind? = when (type) {
        AudioDeviceInfo.TYPE_BUILTIN_MIC -> Kind.PHONE
        AudioDeviceInfo.TYPE_WIRED_HEADSET -> Kind.WIRED
        AudioDeviceInfo.TYPE_USB_HEADSET, AudioDeviceInfo.TYPE_USB_DEVICE -> Kind.USB
        in bluetoothTypes -> Kind.BLUETOOTH
        else -> null
    }

    private fun name(d: AudioDeviceInfo, kind: Kind): String {
        val product = d.productName?.toString()?.trim().orEmpty()
        return when (kind) {
            Kind.PHONE -> "Phone mic"
            Kind.WIRED -> "Wired headset"
            Kind.USB -> product.ifEmpty { "USB headset" }
            Kind.BLUETOOTH -> product.ifEmpty { "Bluetooth headset" }
        }
    }

    private fun idOf(d: AudioDeviceInfo, kind: Kind) =
        if (kind == Kind.PHONE) PHONE else "${kind.name.lowercase()}:${d.address.ifEmpty { d.productName }}"

    /** Every mic available now, phone first, without duplicates. */
    fun available(context: Context): List<Mic> {
        val am = context.getSystemService(AudioManager::class.java)
        val out = LinkedHashMap<String, Mic>()
        out[PHONE] = Mic(PHONE, "Phone mic", Kind.PHONE)
        for (d in am.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
            val kind = kindOf(d.type) ?: continue
            if (kind == Kind.PHONE) continue
            val id = idOf(d, kind)
            out.putIfAbsent(id, Mic(id, name(d, kind), kind))
        }
        // A Bluetooth headset often only shows up as a call device until its
        // mic is switched on, so look there too.
        for (d in am.availableCommunicationDevices) {
            if (d.type !in bluetoothTypes) continue
            val id = idOf(d, Kind.BLUETOOTH)
            out.putIfAbsent(id, Mic(id, name(d, Kind.BLUETOOTH), Kind.BLUETOOTH))
        }
        return out.values.toList()
    }

    /**
     * Turns a saved choice into a mic that exists now. "Automatic" picks a
     * headset when one is connected, because that's the mic closest to the
     * speaker, and the phone mic otherwise.
     */
    fun resolve(context: Context, saved: String): Mic {
        val all = available(context)
        if (saved != AUTO) all.firstOrNull { it.id == saved }?.let { return it }
        return all.firstOrNull { it.kind == Kind.BLUETOOTH }
            ?: all.firstOrNull { it.kind == Kind.USB }
            ?: all.firstOrNull { it.kind == Kind.WIRED }
            ?: all.first()
    }

    /** The input device to ask the recorder for, or null to let Android choose. */
    fun inputDevice(context: Context, mic: Mic): AudioDeviceInfo? {
        val am = context.getSystemService(AudioManager::class.java)
        return am.getDevices(AudioManager.GET_DEVICES_INPUTS).firstOrNull {
            val kind = kindOf(it.type)
            kind == mic.kind && (kind == Kind.PHONE || idOf(it, kind) == mic.id)
        }
    }

    /** The call device that switches a Bluetooth headset's mic on. */
    fun bluetoothCallDevice(context: Context, mic: Mic): AudioDeviceInfo? {
        if (mic.kind != Kind.BLUETOOTH) return null
        val am = context.getSystemService(AudioManager::class.java)
        return am.availableCommunicationDevices.firstOrNull {
            it.type in bluetoothTypes && idOf(it, Kind.BLUETOOTH) == mic.id
        }
    }

    /** A short name for whatever device a recording actually ended up on. */
    fun describe(d: AudioDeviceInfo?): String {
        if (d == null) return "unknown mic"
        val kind = kindOf(d.type) ?: return d.productName?.toString() ?: "unknown mic"
        return name(d, kind)
    }
}
