Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437040;
	b=cTHHNQVe4DP0VfkPbFwOlc4qZui/bVysy2JOEWgZqe/9eIA5Hra+aiNKG3//uYCqGZ1E
	 JX4ZYPe5nQ1hSfzhKYqhzqHJSGE+FQPgc9N82uokMDse+40rjRusIfuyCWoUvVa8jKMHE
	 SOPnIB5h3OC/qWP2/YZVGEnEnYE1cshRVkNlb3jWRuSg7dmwgC4jn5zNH4zTgyEpMIZ41
	 PRc0yTAp0oJ32qa8iTF4rF0Vg4BtED+2Iw3NnuC6M1JbTG7uMDzWZy/XWZ8uPNY5w+gem
	 5t9QTaVCtD8CiKPQ+1HVY46Z0BYBKuiWaf3lwmZnc1eKep5Q0wnfHHTDYkuctKs9nyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437040;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=X9k24CQRvn3BopdZS2o3rNTZqZW02QxJPjC6uxZqHto=;
	b=u8K5/hAsGEXnwvlqwLpnUY+59ChPWWaHP62/zk1JnN9i+uTV64bSYaotFFx/l1ARKuz/
	 1mVj2+7djRbY+zHYy3fKSQWxF8RMaxLzOowAOPJSZyj+psdpEPE4SGJEY7r3rnWLbrc5q
	 XL0WZON8cBoze15gC3/El1HWiExl/wbeh1NipnLhc47grnlsRx/1FaqglPbnAohlybcMa
	 3evQGEwzrM4r2wbP8il+2rTNPC4V2AcSwlWE9OLr/XT9E2sdQfpDlgerX2IKHef2GmBHu
	 Twn2VXfhYGfqBIpH+sPLugyRdWHoM7RnCM8XvsmvjPmR2Jj4k8O5fSumg88pdO0KmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=NNkm7GZO;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F87606A321;
	Wed, 16 Dec 2026 16:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=NNkm7GZO
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id CF02E80968;
	Wed, 16 Dec 2026 19:03:51 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id l3co0l8aLqM0-xdkB4K23;
	Wed, 16 Dec 2026 19:03:51 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797437031;
	bh=X9k24CQRvn3BopdZS2o3rNTZqZW02QxJPjC6uxZqHto=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=NNkm7GZO6w3md4n38NpaGIMBJ54oCzeVTk/xl9YoopCwnITCD8qW1RS2MpVeLjLzs
	 yaU4vkI+GVZMnr0rRnntuSTkUD4u4p4j3Y0Q8Sjgmljj6kSGUHQ2NKNAcatw6BWZPm
	 wZB1IfXFSLf6tDjcMwgsRPERO8tl28qvmOo0ZVdE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 16 Dec 2026 19:03:13 +0300
Subject: [PATCH v5 1/4] efi: earlycon: unmap framebuffer when the console
 is unregistered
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
Message-Id: <20261216-efi-earlycon-v5-1-f6be4b2914b0@yandex-team.ru>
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

EFI earlycon currently unmaps its framebuffer at a late initcall only if
the boot console has already been unregistered. With keep_bootcon, the
console is still registered at that point, so the mapping is retained.

Move the unmap to the console exit callback. This ties the mapping's
lifetime to the console's lifetime and releases it after console writers
have stopped.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/firmware/efi/earlycon.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earlycon.c
index 997f69ce46cbf..4ff21ee4a0526 100644
--- a/drivers/firmware/efi/earlycon.c
+++ b/drivers/firmware/efi/earlycon.c
@@ -44,14 +44,14 @@ static int __init efi_earlycon_remap_fb(void)
 }
 early_initcall(efi_earlycon_remap_fb);
 
-static int __init efi_earlycon_unmap_fb(void)
+static int efi_earlycon_exit(struct console *con)
 {
-	/* unmap the bootconsole fb unless keep_bootcon left it registered */
-	if (efi_fb && !console_is_registered(earlycon_console))
+	if (efi_fb) {
 		memunmap(efi_fb);
+		efi_fb = NULL;
+	}
 	return 0;
 }
-late_initcall(efi_earlycon_unmap_fb);
 
 static __ref void *efi_earlycon_map(unsigned long start, unsigned long len)
 {
@@ -259,6 +259,7 @@ static int __init efi_earlycon_setup(struct earlycon_device *device,
 		efi_earlycon_scroll_up(si);
 
 	device->con->write = efi_earlycon_write;
+	device->con->exit = efi_earlycon_exit;
 	earlycon_console = device->con;
 	return 0;
 }

-- 
2.56.1

