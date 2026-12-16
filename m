Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437043;
	b=kT4SiF7o6XY+wcl1OKjXFs/VJO36dn5UAPXpiqvw17np4Fk3ls+wmpXv995+xw6a6S2W
	 JF5Q7spdP0MC4ZbWrzYrjj+IjPPQlXIbmDSGtUnrnIidB0duhGtXXXz85l8g5ANZLyUmt
	 ps+51lRZUd3ZYF1MsLhwC89yQ4atpBmPmn6GsSsVKqZ5tCT8fLPk6g+KaUZqJQKMIo6VE
	 +U2HKF5hL00lWeKqP0aXY1qAHh4BEbJPHy3+y+r5Uovm41k1SVbekByfYXAm3vxlJt22p
	 S7hwyrRAGZCB16dZ2bwKyMIdwd9ISE7eZodx/jyVC9GAI+eAo/1y/wWZM12dQGlICKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437043;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=slo7j0aJT/9RULDDeEKnhLLV7PGImQo+qHhI+Ecxo/c=;
	b=IUut3g2pF+5XAOunqpmFmmhfqF7D0aljGLav18VHQn5XWqTBM2/bXLf0TyLTJIapliiH
	 8EmNrBw+z3YGLvF4x3UAjWAYC9nU1zZRKNvV2VYU2pTVeXMQAeHZymMHbRIIlbAx9o0me
	 d86n8nJ/HSNzb3cFhO00biXsogR/08ijKl6zcLaN13x+jADLlnBPcXZZ9Y45jZ3ptNbqU
	 NCsaYj3OEawPsvLCCc1zehMJHWWYpsc6AWUKQMCg6vFb4oK5DewpL1dNfaZJJJARSCeyD
	 oYYaiBVUC740gy2PTWaVsZq7dZdBxCrlMsTy9Gs3KgGe//TX+z8BQrIDQfOm651XFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AdnLptz0;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB9C606A68E;
	Wed, 16 Dec 2026 16:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB9C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AdnLptz0
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 838A580F39;
	Wed, 16 Dec 2026 19:03:54 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id l3co0l8aLqM0-1h2M7rJN;
	Wed, 16 Dec 2026 19:03:53 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797437033;
	bh=slo7j0aJT/9RULDDeEKnhLLV7PGImQo+qHhI+Ecxo/c=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=AdnLptz01GTkBkY79AX93PSr02X6KaxbI9PS7FYzd+1v8VJ8nzXVz/lOxc/gkcIHL
	 govEny7qGfPhRezk9zpj4gfyd+KAX60JEB8YUGXnoTibhM/MmEu8FK5lC7W128Os+H
	 Eiq0VQW3wpeNTSg7cn2SJYqacq+IG81DRSXNZGT0=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 16 Dec 2026 19:03:16 +0300
Subject: [PATCH v5 4/4] video: aperture: hand off EFI earlycon on aperture
 acquisition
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
Message-Id: <20261216-efi-earlycon-v5-4-f6be4b2914b0@yandex-team.ru>
References: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
In-Reply-To: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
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
called. The option is opt-in, default behavior is preserved.

When handoff option is effective, unregister the EFI earlycon when a
graphics device driver acquires aperture (unless it was unregistered
earlier).

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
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

