Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591137;
	b=crYe4ogbdE9cvHQO8N+R6BxXufMQAmK7a9im4RS8s+FT+ExAkhTIERhLdhrqN60QLNe+
	 /QJBUb6yk3X0ZEetK8tT6o4Bi7coQtzDBOTTZMLBYL7PAn6BNE77xLwFWXQ4L8v8PLrwh
	 hpVV9piFXXhbrEPdu7t1Ezn22RvydmWL1UbZnzj7TniCNu/Hrdf86TdL7i2t569E8eJ3/
	 Iz8yI2SUFof0shxuH0eqYgQRtY8AOdYx6kLi6HL8hFhZB7oR4cWmFlkx5SjT6TJ4TNz0c
	 1q3dXuOPsGU7H4jo+uOHE397kx6MH2jUQKtxt5x1vPvZI4vyuyeBXUpXOXzBW60Uzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
	b=gC9YRREx5+NLZGh8qM0oPfqiXkIBPY3N0NKXfe2muGX4SAVDtupzsUbSZ3BcFSN0fQ8t
	 FCjO/JeF87Eu+9bvU2uTy451/wCOyHRF8qcgKm1AVUGG2BF5C7wlNy3tFW2Rzs5mG6wLF
	 lenEMWeH7qrk5qOJU4LEemedwE7dox+QFWYN1f7hFmnVI825aYfQ6U4v1R5MEBIqAehaK
	 XEtrYtNlIeoYCK4u9PCT8v9yGdcxJ0d60mGKjSprPQs/L4+nCUnyO2X2s6eXbiM21A/e/
	 rVbwwanH9RDSwS0i3e3W6xNdFRsddPD5Vy0uqyZAqtis47WDuYy5waSYx4EEaAXeW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBC960A2603
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBC960A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so408190f8f.0
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=05gzRd9zgKVJGaETfgK2nKfjQ0koUXbzMWnx8ohlNwgSe2ihUX4keR5CDCVd5rtmtL
         HA51y+5CrZC8Q1bxvS68O+LwpdF4iNArtBzHN0kaN+ax1b6b2OOI7qAHVDDr28ANxNJz
         GQm6lPMw+cxRrbGMgV8VhAQ3QnmiR3gfg6YNrVHNM0Ui/LrZzQilhwDGB/x43rUnPcBm
         eJKbCHH2UsRtvN5RzoRxyZGJwPz8JB7JBpRF1OPotaF9f7dG+KVWLGUDvM71IFLMV6fj
         DvXo804LFFhmCpheQ7vrSP5xba1TTYW118i1mOqXYVlbfrLbgdA+bLiuJ1SlX2QPX6VD
         NxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=T39o+pNP6KQyVnRrLP+JvC/Su3iDsY2XG95PsAZ1A0uAq+Oh+AZBZR9I6RETia7Q4l
         mTKzzwEHzyutJ8dRXFqXWMX925fsZXuhh7Kidrx227gK/gHPVnUoHmoxBNArKE6J+FFZ
         dWzsQYpqhUquA/6LAV7kHry/nHjaNLg3pWJfUKheq7pu93TFLplg52qerreI1mA444+Z
         Fl+ViEkGfHGh2cAfVrOiTiBRsqHfByavIei4+SfjEAHRlRcvU8Puw/VZS1c44KymZWXq
         e7g6tz9EFWcPa6bO04YfpoWz6AwBYkcc32j4o7p4R/YWPBH/P2ZDn2IDlCx9J+RLyTz6
         7gBA==
X-Forwarded-Encrypted: i=1; AL+hErFi/Rc8LOaGdudh26hvM10TofLYoMKKoPwUi67h9E2HXPMdXFc8r/hI4tk4SPfxjeKxgvFWpebRVss=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKy9op/QXoauVAH1K9gXfggcxMwZZCyc3NC1qL2PTtAO2FlZyd
	iicmjIXqNKuqofgu86iUI8/8tUJf20AjmOqlYci6a9Y+OCn2Z6Yz4iX3
X-Gm-Gg: AZFdTZffWZA5rjWG/hPZb8JNd+fPXHDp4eHYpd+7/R7G8NGv29FIc6kg++mHRcUVn2a
	NHyD89unkiOVjraZvtOeFhe+nQ2KTbEL0Gppd0+gOkbBS9P2H9uARaef7i5pG8XTGG7K9cB52rF
	pjsBYFxVGh2OFAEfp40hdKwA5Ugfx890a5oWFxi0NQ0UyWL4q10RvJw7Ebkl6eStSzfbZ6jgiLf
	kOxL6OvmskSb5nvUADTSaOJwViXk5R+Xyt2qsHBENV09OBubf9mH5E9wvDlzc1h9oj8wdTHFiAm
	xFRDb5Ny1vdwqtur0rKR+4ByCyM5FaBcCpnNa+sEVqWADY9bKcXZzUlcIRkOIPvEmhyWowXguiT
	9fmKGLyHe81MW9QfJ0cYGK7uk/YB0pYSaGEnEvOLpZYt3fQKsRkjBglz3SuO1aEYRpVEqji9Pzt
	TnPpeXQGOvf8wXMorE8GOH8E+r8TYgA6DU9SnTKspM/fUYnaVSYXPfKltNkB75ChtK8PSVKy066
	MvFxd3RdCepHTvHB9tobGOvZrGV2/9wnl+ss9NQqxIeqWWK1zxLSvRsPPyTdo8oIK/I1ocmMyAE
	EPcEBXLORyqp1fwhzEvVBKgyd2/MZCUnjpEaQlvaijipvdpNPZcoDxMGCSksCQmpGJ8zn9TZ9ki
	lAA==
X-Received: by 2002:a05:6000:1863:b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4edebf65dd9mr1123402f8f.1.1797591134559;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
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
Subject: [PATCH v8 6/6] drm/client: splash: pick the image source in one place
Date: Fri, 18 Dec 2026 11:52:00 +0100
Message-Id: <20261218105200.1179158-7-maximpedraza@gmail.com>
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

The client chooses between two sources with a boolean: the BGRT if the
firmware left one, otherwise the BMP loaded as firmware. A third one is
coming, and with it an order of preference that a boolean cannot hold.

Name the source in use with an enum, picked once by
drm_splash_pick_source(), and have drm_splash_image_load() switch on
it. No functional change.

v7:
- DRM_SPLASH_SRC_FW for DRM_SPLASH_SRC_BMP: the BGRT is a BMP too

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/drm_splash.c | 46 ++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_splash.c b/drivers/gpu/drm/clients/drm_splash.c
index e90e441c820f..44546c969d1f 100644
--- a/drivers/gpu/drm/clients/drm_splash.c
+++ b/drivers/gpu/drm/clients/drm_splash.c
@@ -39,6 +39,16 @@
  * a static image.
  */
 
+/*
+ * Where the image comes from. drm_splash_pick_source() sets the order of
+ * preference; NONE is zero, so that a new splash starts without a source.
+ */
+enum drm_splash_source {
+	DRM_SPLASH_SRC_NONE,
+	DRM_SPLASH_SRC_BGRT,
+	DRM_SPLASH_SRC_FW,
+};
+
 struct drm_splash_scanout {
 	int id;
 	/* Modesets scanning this buffer out, by position in the list */
@@ -93,7 +103,7 @@ struct drm_splash {
 	const struct firmware *fw;
 	void *map_data;
 
-	bool use_bgrt;
+	enum drm_splash_source src;
 };
 
 static struct drm_splash *client_to_drm_splash(struct drm_client_dev *client)
@@ -441,7 +451,7 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 		return -EINVAL;
 	}
 
-	if (splash->use_bgrt) {
+	if (splash->src == DRM_SPLASH_SRC_BGRT) {
 		x_pad = efi_bgrt_image_offset_x();
 		y_pad = efi_bgrt_image_offset_y();
 
@@ -511,13 +521,31 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 static int drm_splash_image_load(struct drm_splash *splash, const u8 **img_data,
 				 size_t *img_data_len)
 {
-	if (splash->use_bgrt)
+	switch (splash->src) {
+	case DRM_SPLASH_SRC_BGRT:
 		return drm_splash_bgrt_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_FW:
+		return drm_splash_fw_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_NONE:
+		break;
+	}
 
-	if (!IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
-		return -ENOENT;
+	return -ENOENT;
+}
+
+/*
+ * Pick the one source the image will come from: the BGRT is whatever the
+ * firmware shows, and the BMP loaded as firmware is the fallback. With
+ * neither, only the background colour is drawn.
+ */
+static enum drm_splash_source drm_splash_pick_source(struct drm_splash *splash)
+{
+	if (drm_splash_bgrt_available(splash))
+		return DRM_SPLASH_SRC_BGRT;
+	if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
+		return DRM_SPLASH_SRC_FW;
 
-	return drm_splash_fw_load(splash, img_data, img_data_len);
+	return DRM_SPLASH_SRC_NONE;
 }
 
 /* At unregister, once nothing else can use the image */
@@ -872,10 +900,10 @@ static void drm_splash_rebuild(struct drm_splash *splash)
 
 	if (!splash->source_picked) {
 		splash->source_picked = true;
-		splash->use_bgrt = drm_splash_bgrt_available(splash);
+		splash->src = drm_splash_pick_source(splash);
 
-		/* If no other image has been loaded, try to load a BMP as firmware */
-		if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW) && !splash->use_bgrt) {
+		/* The BMP loaded as firmware is the only source that arrives later */
+		if (splash->src == DRM_SPLASH_SRC_FW) {
 			ret = drm_splash_fw_request(splash);
 			splash->fw_requested = !ret;
 			if (ret)
-- 
2.39.5

