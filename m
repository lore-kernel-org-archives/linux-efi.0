Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591129;
	b=Rwwz5jd9mKaAyHFEAjUNKkv5VKRcsXYUX2BVNoKs5EbOaeRyivKAvOHBgRTBgRTFI5Lz
	 BJswMBBmrm1f+n6dl+Jfh37rk23Radz4j+K2gq1r3cjllcN7LxYffp433x1pnNKHF40/d
	 0swRUzvTp8s3iXMs9PdEOyZh/lFnXh0by1XZfC9Nu/l6zfZXjuExzlX9fb0Hg2nVMCvW7
	 5YjuTpVRy1mSSb4E1yeBide7NX6GfD1HCuTz8T60MqOKLJjRy2DYp1bFrUFbtvyIAgdbM
	 ViRHCjEniEhaUWZaSiBNnN6C/DjCaflRn4gAnlVEg7VEOK4g77nuKmLMWhev8ypfCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
	b=cDDmwgKdlICUZL21euIw2PqCppDBeXI9ar1MZdyM+DP74o09dvpu2QD5ZzE6PLBW934Y
	 FSGBwEajsBgiP/ms1BTo8/jLrGXylYYuPrDbdqTXwY4eHsd22nXfFbVf7kJ4N4vvXPI+5
	 KIQu0NsXdhxBwEEsViGOdxmdwIfg7tc5mDTkFowUYn2ctE/cmKgHm9ia9egv5WJQsz8fe
	 Nc8WdhyHvXZd62vjD8MCEgrYPMQwf8sm7cK4E+rY9QxKgfOkV9RdPnTR+xFoi3H4xEXs8
	 sHf+u+a4cDYVHFLCwOeGmMo0Snlx5hk7+ttf4AMbBnT2BhYVxTUJH1SHq6xK1gVTAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACEF606A339
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACEF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1460002f8f.2
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 02:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591127; x=1798195927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=osdpCWq4L/K30jz7ODvZaKgkOzOB+RttTyK9XFOm62qDJBg3NDhyomyfc26zXxbEQM
         XezxGcbNpXtifhTuQ2MnZu1V7d3ut0TJSGB3kolba8Qw0uZzvr6kafW14LH5V+jN6SAN
         t5tqrO7QWDtpLy0wm0dl5KekqBZZ/N+2asyjkH+XE+/4KBnJ6jXdcOHSWq6H8P+E8oYx
         9IxCuAzmnPJ4iZ3rlK6tYE/DqcEB97LaXTiZlRYJpqY5ZL7Z0wJLfbappEGqRbbG/H97
         y5iF8jQusJkdOjU4ndH9Eo0AiXU5aqLmBA3BUpG/omr3Xli3OKj3u7zj3sS91BMKtdDe
         ZRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591127; x=1798195927;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=IMnqiKH2gjvijV9qo0hbmyyeQaV5oZLu4isMhT72i8SyNbDJWETYedrBZO5Lk3LjSY
         7frHvRq6Lc38y+tcoUdUapasBsYx3zFNKvAS7eZrrMByaub1CLXTM2/Mc+lIpf3kvoLU
         vNSOBsuXuZPgh54fD2iXuK7vkoVMrVjAzk3ZDU60+syGkReUsXe3fBWd+umhuJtC8k3k
         /V1aKrq/swMHVEMmDftUyMRdqyt8LacioyupXMdnlr3GwKTVJGDP6QMSA+s1a3U8+rmm
         3eEwlIt+6JgyTv/uedLWHNZOG+6Lss23oFQrt9xXS7uBAg5r9469i99lokga2plEuCmG
         703A==
X-Forwarded-Encrypted: i=1; AL+hErH8pQmgoaZGrK+fXUYdmmO5diFpzAiEvINFO5S19hZNv7rnXg/2413dsSE9/n19gugDTej9UNKK5Oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDzHuHtlzNrZVE0NtoM8T4qRZr8usKVJw/92wY50NgvEStwVGM
	uwOCsWndrkmAQ20HyjHF2q4fXARPLsJkbmA6nE3J2+x03PMFBifiqlrT
X-Gm-Gg: AZFdTZfDiXdpK6RM20tLSEYrsg7yN3+xVxfnZBKat0TjDpWSi2jwwACsfCpXRzNNwXM
	L4UYO5w90h2YNosPZio4p92Ragda3R1tbGeBt/eus6UquITLgIoVjC2URfEzNA6/Q9tu/r5kKYW
	1UskkUzPN9Djqe2eYBlGC5gCZREQ6O5Z+q2IfXm0pM9L8FbrZCNzMOWP3IBluEAyv6MfFqHdWWI
	hajo3FPhmNTccgcDV3okqWy2Er9M6z8Z6s9tmGdCCCVChKYRTEomjzkSm18F63sA7LMHXEFhAZu
	ej7PwWBMxjaiqaRBCN3EI3aGeOq3JGHnt/6167RVk2VgmC02Zacc4OLYC/3l3Gl9llX3JCS9Mjo
	zy4BQHTHfHLCZkvStSH4f0kmRM10F4DAzkzSQ6Tc2Jia7ItM2i790xDogP3shuNFEO8gJiKmbL5
	fadSi5jaHGArnHIyRbP+3OZ6Yuy6Ap/GKqqM9rPaYYP74a6zseIQme4rltPauAZATIe7GC1qQFF
	XgYt9leL39NmtNGYOcDcSa7Gh78Iiui+BefbIsjVK/uXR95UjfJzIaAJu/Txyt0u6Vdp/QW8sYr
	CYNqAoDUGtCM/Fm/6BnELwYa528mSrTupjufBhcNKdXkdFFM3rsfkntOhDxPvs3NXXUP/KHov8n
	ShA==
X-Received: by 2002:a05:6000:26cf:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4ec1efbc0a3mr8883007f8f.43.1797591126911;
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/6] efi: bgrt: add accessors for the boot graphics
Date: Fri, 18 Dec 2026 11:51:56 +0100
Message-Id: <20261218105200.1179158-3-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DRM splash client shows the boot graphics the firmware left behind,
and needs the image address and size, its offsets and the status bits.
Reading them from bgrt_tab and bgrt_image_size works with drm_client_lib
built in, but it can be a module, and neither is exported:

  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_tab' undefined!
  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_image_size' undefined!

Rather than export the data, add an accessor for each of them, exported
GPL only, with stubs in efi-bgrt.h for CONFIG_ACPI_BGRT=n so that users
need no #ifdef of their own. The variables stay global for
drivers/acpi/bgrt.c, and are only written by efi_bgrt_init(): mark them
__ro_after_init.

The table gives the image address as a u64. efi_bgrt_has_image() only
says yes when phys_addr_t can hold it, and the address and size are 0
when it says no, so that they never disagree on kernels with 32-bit
physical addresses.

Reported-by: Mario Limonciello <mario.limonciello@amd.com>
Closes: https://lore.kernel.org/dri-devel/5d7067de-97b7-4232-9cf6-e4b978696482@amd.com/
Suggested-by: Jani Nikula <jani.nikula@linux.intel.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/firmware/efi/efi-bgrt.c | 76 ++++++++++++++++++++++++++++++++-
 include/linux/efi-bgrt.h        | 39 ++++++++++++++++-
 2 files changed, 112 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/efi-bgrt.c b/drivers/firmware/efi/efi-bgrt.c
index 1da451582812..8f5f5edf5ede 100644
--- a/drivers/firmware/efi/efi-bgrt.c
+++ b/drivers/firmware/efi/efi-bgrt.c
@@ -16,8 +16,8 @@
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
 
-struct acpi_table_bgrt bgrt_tab;
-size_t bgrt_image_size;
+struct acpi_table_bgrt bgrt_tab __ro_after_init;
+size_t bgrt_image_size __ro_after_init;
 
 struct bmp_header {
 	u16 id;
@@ -89,3 +89,75 @@ void __init efi_bgrt_init(struct acpi_table_header *table)
 out:
 	memset(bgrt, 0, sizeof(bgrt_tab));
 }
+
+/**
+ * efi_bgrt_has_image() - Whether the firmware left a boot graphic
+ *
+ * Return: true if the BGRT points at a BMP image, which efi_bgrt_init()
+ * checked and reserved, at an address that phys_addr_t can hold. The
+ * other accessors only mean something when it returns true.
+ */
+bool efi_bgrt_has_image(void)
+{
+	return bgrt_tab.image_address &&
+	       bgrt_tab.image_address == (phys_addr_t)bgrt_tab.image_address;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_has_image);
+
+/**
+ * efi_bgrt_image_address() - Physical address of the boot graphic
+ *
+ * Return: the address of the BMP image, or 0 if there is none.
+ */
+phys_addr_t efi_bgrt_image_address(void)
+{
+	return efi_bgrt_has_image() ? bgrt_tab.image_address : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_address);
+
+/**
+ * efi_bgrt_image_size() - Size of the boot graphic
+ *
+ * Return: the size of the BMP image, as its header gives it, or 0 if there
+ * is none.
+ */
+size_t efi_bgrt_image_size(void)
+{
+	return efi_bgrt_has_image() ? bgrt_image_size : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_size);
+
+/**
+ * efi_bgrt_status() - Status field of the BGRT
+ *
+ * Return: the status byte. Bit 0 tells whether the image is still on
+ * screen and, since ACPI 6.2, bits 1-2 how far it has to be turned to show
+ * upright (ACPI_BGRT_ORIENTATION_OFFSET).
+ */
+u8 efi_bgrt_status(void)
+{
+	return bgrt_tab.status;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_status);
+
+/**
+ * efi_bgrt_image_offset_x() - Horizontal position of the boot graphic
+ *
+ * Return: the X offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_x(void)
+{
+	return bgrt_tab.image_offset_x;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_x);
+
+/**
+ * efi_bgrt_image_offset_y() - Vertical position of the boot graphic
+ *
+ * Return: the Y offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_y(void)
+{
+	return bgrt_tab.image_offset_y;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_y);
diff --git a/include/linux/efi-bgrt.h b/include/linux/efi-bgrt.h
index e6cd51005633..1c287e5fd388 100644
--- a/include/linux/efi-bgrt.h
+++ b/include/linux/efi-bgrt.h
@@ -9,7 +9,14 @@
 void efi_bgrt_init(struct acpi_table_header *table);
 int __init acpi_parse_bgrt(struct acpi_table_header *table);
 
-/* The BGRT data itself; only valid if bgrt_image != NULL. */
+bool efi_bgrt_has_image(void);
+phys_addr_t efi_bgrt_image_address(void);
+size_t efi_bgrt_image_size(void);
+u8 efi_bgrt_status(void);
+u32 efi_bgrt_image_offset_x(void);
+u32 efi_bgrt_image_offset_y(void);
+
+/* The BGRT data itself; only valid if efi_bgrt_has_image(). */
 extern size_t bgrt_image_size;
 extern struct acpi_table_bgrt bgrt_tab;
 
@@ -21,6 +28,36 @@ static inline int __init acpi_parse_bgrt(struct acpi_table_header *table)
 	return 0;
 }
 
+static inline bool efi_bgrt_has_image(void)
+{
+	return false;
+}
+
+static inline phys_addr_t efi_bgrt_image_address(void)
+{
+	return 0;
+}
+
+static inline size_t efi_bgrt_image_size(void)
+{
+	return 0;
+}
+
+static inline u8 efi_bgrt_status(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_x(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_y(void)
+{
+	return 0;
+}
+
 #endif /* !CONFIG_ACPI_BGRT */
 
 #endif /* _LINUX_EFI_BGRT_H */
-- 
2.39.5

