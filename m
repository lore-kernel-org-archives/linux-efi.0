Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924495;
	b=qxylsFzhpSLr1LT51nkzjNpjdlgiUsz7ehSBF1YcSPpjsUb6KmyKANoYFknmomIgL0KW
	 CBYnGgkRi3tTvCjELDx/Av46OUEgiSYkN/8qDrWRFnPUDssl+yzFzocTCxOB0yiEnskVe
	 aupUdV8B0aKpzW6J6Ads37pAwReQZH+7AEuvF4l4BPYIE9ZrszVDhJ6AxcBPX0Jt7qlUn
	 yuagZ48lu2E2BboLCqaa0HPLHK6mpeqImBK3XG919eZy1L4V52V4zP95k7mSQxVVtZ2cq
	 LSokaO4FM3TnbAi3A+8IVwkSWhg0RPKhr+6sAfhPWl3h90hL1B9IaApcK/3BkDCZkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924495;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OqdMasHrHcKGha/PZLo9skthT30erPiOjBi+FmC+jCQ=;
	b=leSMjhExv8TSbpVZ48FdhlYQES1vDmQBYiZcMy6Wt3SV/bdMqAdZYulnlEEpWhzVG2HX
	 Xb9shwDZM53MlG4LR0eqQR84xtm90vIwJrrhlqn8wF3xrZjUE7CeNqmizWEZsuG9CaWeu
	 JMp6XRW+WN70eEzepVvouu3dVWDKA4AZEU1kGPeyPp7+7r2GtdJD1CAXpnt7sdIli576w
	 Be+G81yiTLiuhFCF9EjN16oU/9GFeC1UzjrxBkF6eDIBB8t3juWcDnDE6Kc/zJbq+jUF7
	 E92cyNbybka4eMU7GnD8q+6YMbYxqDW4MGF9dNndFRmKT0UMp9k/eYGKdKLJvDmw3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=h+eICEt2;
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5EE606A334;
	Thu, 10 Dec 2026 17:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=h+eICEt2
Received: from mail-nwsmtp-smtp-corp-main-66 (mail-nwsmtp-smtp-corp-main-66.yp-c.yandex.net)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 30213C07C2;
	Thu, 10 Dec 2026 20:41:28 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-66 with ESMTPSA id JfXLnW1Xva60-mjO1WkUv;
	Thu, 10 Dec 2026 20:41:27 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796924487;
	bh=OqdMasHrHcKGha/PZLo9skthT30erPiOjBi+FmC+jCQ=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=h+eICEt2BcpB0fyy32YYkMcIj+Gd2QlBBh0q59ov6AZQCwNn2WLoROPAujxePFrfN
	 TB4qajScCSuhRReRhESZJvms7R+r8n/OtX7ALDyNrcfl54upS8Xo+1ynkx5HeQgwOg
	 IuYn2C+8+KnE0kO6VauPonNwvMrC2g8mRMlLdSfo=
Authentication-Results: mail-nwsmtp-smtp-corp-main-66; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Thu, 10 Dec 2026 20:41:12 +0300
Subject: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on aperture
 ackquisition
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
In-Reply-To: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
To: Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, 
 Helge Deller <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

With keep_bootcon, EFI earlycon can keep writing to the firmware
framebuffer while a graphics driver takes over. Add a handoff option
that unregisters it after framebuffer/drm device successfully acquires
its aperture or when a conflicting-device removal helper is
called. The option opt-in, default behavior is preserved.

When handoff option is effective, unregister the EFI earlycon when a
graphics device driver ackquires aperture (unless it was unregistered
earlier).

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++-
 drivers/firmware/efi/Kconfig                    |  1 +
 drivers/firmware/efi/earlycon.c                 | 36 +++++++++++++++++++++++--
 drivers/video/aperture.c                        | 13 ++++++++-
 include/linux/efi.h                             |  7 +++++
 5 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd94..829bb01cc10d0 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1532,7 +1532,10 @@ Kernel parameters
 			memory mapped framebuffer (if available). On cache
 			coherent non-x86 systems that use system memory for
 			the framebuffer, pass the 'ram' option so that it is
-			mapped with the correct attributes.
+			mapped with the correct attributes. Pass 'handoff' with
+			keep_bootcon to retain EFI earlycon until a graphics
+			driver acquires a firmware framebuffer aperture. Options
+			may be combined, e.g. earlycon=efifb,ram,handoff.
 
 		linflex,<addr>
 			Use early console provided by Freescale LINFlexD UART
diff --git a/drivers/firmware/efi/Kconfig b/drivers/firmware/efi/Kconfig
index 29e0729299f5b..3dcfcd64b1f32 100644
--- a/drivers/firmware/efi/Kconfig
+++ b/drivers/firmware/efi/Kconfig
@@ -219,6 +219,7 @@ config EFI_DISABLE_PCI_DMA
 config EFI_EARLYCON
 	def_bool y
 	depends on SERIAL_EARLYCON && !ARM
+	select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)
 	select FONT_SUPPORT
 	select ARCH_USE_MEMREMAP_PROT
 
diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earlycon.c
index 4ff21ee4a0526..1ec2bfd42bf05 100644
--- a/drivers/firmware/efi/earlycon.c
+++ b/drivers/firmware/efi/earlycon.c
@@ -14,15 +14,25 @@
 
 #include <asm/early_ioremap.h>
 
-static const struct console *earlycon_console __initdata;
+static struct console *earlycon_console;
 static const struct font_desc *font;
 static u16 cur_line_y, max_line_y;
 static u32 efi_x_array[1024];
 static u32 efi_x, efi_y;
 static u64 fb_base;
 static bool fb_wb;
+static bool fb_handoff;
 static void *efi_fb;
 
+void efi_earlycon_unregister(void)
+{
+	if (!earlycon_console || !fb_handoff)
+		return;
+
+	if (console_is_registered(earlycon_console))
+		unregister_console(earlycon_console);
+}
+
 /*
  * EFI earlycon needs to use early_memremap() to map the framebuffer.
  * But early_memremap() is not usable for 'earlycon=efifb keep_bootcon',
@@ -216,6 +226,28 @@ efi_earlycon_write(struct console *con, const char *str, unsigned int num)
 	}
 }
 
+static void __init efi_earlycon_parse_options(const char *opt)
+{
+	fb_wb = false;
+	fb_handoff = false;
+
+	if (!opt)
+		return;
+
+	while (*opt) {
+		size_t len = strcspn(opt, ",");
+
+		if (len == 3 && !strncmp(opt, "ram", len))
+			fb_wb = true;
+		else if (len == 7 && !strncmp(opt, "handoff", len))
+			fb_handoff = true;
+
+		opt += len;
+		if (*opt)
+			opt++;
+	}
+}
+
 static int __init efi_earlycon_setup(struct earlycon_device *device,
 				     const char *opt)
 {
@@ -230,7 +262,7 @@ static int __init efi_earlycon_setup(struct earlycon_device *device,
 	if (si->capabilities & VIDEO_CAPABILITY_64BIT_BASE)
 		fb_base |= (u64)si->ext_lfb_base << 32;
 
-	fb_wb = opt && !strcmp(opt, "ram");
+	efi_earlycon_parse_options(opt);
 
 	xres = si->lfb_width;
 	yres = si->lfb_height;
diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
index 2b5a1e666e9b2..249b037562103 100644
--- a/drivers/video/aperture.c
+++ b/drivers/video/aperture.c
@@ -2,6 +2,7 @@
 
 #include <linux/aperture.h>
 #include <linux/device.h>
+#include <linux/efi.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
@@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
 					      resource_size_t base,
 					      resource_size_t size)
 {
-	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
+	int ret;
+
+	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
+	if (!ret)
+		efi_earlycon_unregister();
+
+	return ret;
 }
 EXPORT_SYMBOL(devm_aperture_acquire_for_platform_device);
 
@@ -284,6 +291,8 @@ static void aperture_detach_devices(resource_size_t base, resource_size_t size)
 int aperture_remove_conflicting_devices(resource_size_t base, resource_size_t size,
 					const char *name)
 {
+	efi_earlycon_unregister();
+
 	/*
 	 * If a driver asked to unregister a platform device registered by
 	 * sysfb, then can be assumed that this is a driver for a display
@@ -349,6 +358,8 @@ int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *na
 	resource_size_t base, size;
 	int bar, ret = 0;
 
+	efi_earlycon_unregister();
+
 	sysfb_disable(&pdev->dev);
 
 	for (bar = 0; bar < PCI_STD_NUM_BARS; ++bar) {
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 3ac5befcfbc05..615202866223f 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -719,6 +719,13 @@ efi_guid_to_str(const efi_guid_t *guid, char *out)
 }
 
 extern void efi_init (void);
+#ifdef CONFIG_EFI_EARLYCON
+void efi_earlycon_unregister(void);
+#else
+static inline void efi_earlycon_unregister(void)
+{
+}
+#endif
 #ifdef CONFIG_EFI
 extern void efi_enter_virtual_mode (void);	/* switch EFI to virtual mode, if possible */
 #else

-- 
2.56.1

