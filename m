Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258952;
	b=ZicUb6E7f0lSxo3kcCPjIEUSInFJj15wr2XAPqdPQLJ1MVhkd/8j/qwYG0XMelIKkc7q
	 Sf7DA+t0yBXsf1WEIktzpGvpUzCsVqjkFvMxaR4/M92hc18pYWu0GrMumMWo9qm1i/436
	 tF5yqe0F5UiqEXA5NlmNv+Xlf2r81xAMHpUe14P0aezoNp4DECEzUSz+AW6nxTAAzE0o4
	 SIAUovBY7Y+T5ItbWroG1Bzfwp29pcxM/N3X2FmWnelquwAxjvtFkz2OqkkOFs94vPghg
	 aMrcC2GKeTqTYl2/bIvi9kvHlk53O73AIHlvagPpXpnV0CbqlgWgFASxYatzZTic26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258952;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bf2NcT3w5+yy9S+Ki66Hht7rTJfzgnsSg4Lv6tUsnGc=;
	b=ovbeEZcTH8kXGY1bKgEQAwPCRVVwylGDHbLUKFauvtUpELl1idE8UA/RWsOEgYNyYG5R
	 qovb+HCESiRH+1JNyrH4PW4eBYbknp8D3FypPX+Pj1psnPErdvI9KXhZq+ubAABU8GQrT
	 NNo1TE30JVTl+/6wPhNjlvF7pcu+KJr73x0UD9ZlmQF6rwJa4iQ+n1iZDaB0suKExsxnL
	 hNBpOBfWMt/S4JKHo5aZJOQuvtXMepV8DyyEKmsFdQgla3U53/IgUkgBltm9h7b3ZNtT1
	 WVpT+zYpEjDW3TVKy0Ks3GsfJHeh27aqsWf1p7ead2r0fZCUoWCrRrC8/yw+UbxEP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=shTnlPf4;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C8D606A329;
	Mon, 14 Dec 2026 14:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=shTnlPf4
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 1F18480E82;
	Mon, 14 Dec 2026 17:35:49 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id hZYi4M1aca60-sEMooen8;
	Mon, 14 Dec 2026 17:35:48 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797258948;
	bh=bf2NcT3w5+yy9S+Ki66Hht7rTJfzgnsSg4Lv6tUsnGc=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=shTnlPf4fbo2LUOSivJO3p0DW/CYvrFCQ+19USOd56rep4AzP+PpM2z+G8Oh5GJ4N
	 rfOTwhDetgUOJ0ShylzVGnrCKiItsQTkPoWSf4psmuYq9pqBHCo+iPgO4t8VDzQp2X
	 QzjakvXjSZhVW+i7ozDbpwNKbMOARwZQ0YLHGRrk=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Mon, 14 Dec 2026 17:34:13 +0300
Subject: [PATCH v4 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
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
Message-Id: <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
In-Reply-To: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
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

efifb and simplefb acquire their framebuffer apertures after mapping the
framebuffer. Move acquisition ahead of mapping, so each driver claims
the range before accessing it.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/video/fbdev/efifb.c    | 12 +++++++-----
 drivers/video/fbdev/simplefb.c | 11 ++++++-----
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/video/fbdev/efifb.c b/drivers/video/fbdev/efifb.c
index 6361861b3ccf3..28295829932b1 100644
--- a/drivers/video/fbdev/efifb.c
+++ b/drivers/video/fbdev/efifb.c
@@ -478,6 +478,13 @@ static int efifb_probe(struct platform_device *dev)
 			mem_flags &= md.attribute;
 		}
 	}
+
+	err = devm_aperture_acquire_for_platform_device(dev, par->base, par->size);
+	if (err) {
+		pr_err("efifb: cannot acquire aperture\n");
+		goto err_release_fb;
+	}
+
 	if (mem_flags & EFI_MEMORY_WC)
 		info->screen_base = ioremap_wc(efifb_fix.smem_start,
 					       efifb_fix.smem_len);
@@ -569,11 +576,6 @@ static int efifb_probe(struct platform_device *dev)
 		goto err_unmap;
 	}
 
-	err = devm_aperture_acquire_for_platform_device(dev, par->base, par->size);
-	if (err) {
-		pr_err("efifb: cannot acquire aperture\n");
-		goto err_fb_dealloc_cmap;
-	}
 	err = devm_register_framebuffer(&dev->dev, info);
 	if (err < 0) {
 		pr_err("efifb: cannot register framebuffer\n");
diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplefb.c
index 60e5dcec201ff..f682ead384bf6 100644
--- a/drivers/video/fbdev/simplefb.c
+++ b/drivers/video/fbdev/simplefb.c
@@ -599,6 +599,12 @@ static int simplefb_probe(struct platform_device *pdev)
 	par->size = info->fix.smem_len;
 
 	info->fbops = &simplefb_ops;
+	ret = devm_aperture_acquire_for_platform_device(pdev, par->base, par->size);
+	if (ret) {
+		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
+		goto error_fb_release;
+	}
+
 	info->screen_base = ioremap_wc(info->fix.smem_start,
 				       info->fix.smem_len);
 	if (!info->screen_base) {
@@ -632,11 +638,6 @@ static int simplefb_probe(struct platform_device *pdev)
 	if (mem != res)
 		par->mem = mem; /* release in clean-up handler */
 
-	ret = devm_aperture_acquire_for_platform_device(pdev, par->base, par->size);
-	if (ret) {
-		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
-		goto error_genpds;
-	}
 	ret = register_framebuffer(info);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Unable to register simplefb: %d\n", ret);

-- 
2.56.1

