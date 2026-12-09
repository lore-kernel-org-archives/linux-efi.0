Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857073;
	b=5e2QRTXd/2uYrD+UraJ/MU3VnEJL1YQoX3rHVAkKyEDREKvQdAoZYGinyNtaPFe7HTTE
	 4etPKhWFtv94EM2syoORvT4GsqHPZgDYm3GenRskqEon+owoTv1zFhqwa7FJWZY3zj0dI
	 Gm41XlV52ptFIq0JYSn5N3xdiSY6BkPSO1Npa+343xQ+7bcSpRv+IwsLHqxPHXQbN8Xj1
	 lDILCN7Hkn7T0pdfxcA1GifFXY0V5oPsfNRXJnzLNtPcTXZZbhL30Q1uhcoHzRxFSTa1X
	 xePtJJLVgbFdDALxxTezj7DwoQZ1kN6U02svHN8x+g5xkCyJxYLkeMBk6TpH5MCVJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857073;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=P2tlW6tTXzZn1CN88436JGJFpXFiMtNPrRCghxhgmLA=;
	b=HT6pheP3elRT1pGsdpOmeuI4FQ3ahwoG8GaWfqp+NNvoDIRYofTXWZawC2gj4Zv4qUdO
	 dZsQpGM4B1JbUmCdfPA9WoXwv6ziklXGtu6O/r6feslfsfmiFzxwA9Y1Dn25YPv92j0A1
	 ZXAYo9NK2flbSpDkHHAc/3cRAduq8ur3HM4Ej9V4nPL0dp4j3AyPHJ/vKHP35uXRyinRh
	 ZFjjRm8J+kc6QR5ja17MMxeqPgi+JerhW4SvsdW8Atu5B3JxSuYM0c4snHTiFasgY+MsC
	 90pkc1+cckqeN35tT/wmkTzY2So2fNiQkEhOmSemcxFfksY1LZa0vC0721BMTcHzbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ealtfh3i;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B484606A31D;
	Wed,  9 Dec 2026 22:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B484606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ealtfh3i
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id E77D880833;
	Thu, 10 Dec 2026 01:57:42 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id bvbwd51WXmI0-0UygiNLR;
	Thu, 10 Dec 2026 01:57:42 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796857062;
	bh=P2tlW6tTXzZn1CN88436JGJFpXFiMtNPrRCghxhgmLA=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=ealtfh3iM9OkKnYU1t/+3brVHpvxErcd7KOK1kgvpsXLZjXL2BOKqV4lQ9P2Gdhff
	 IjHZUiph6FRNGAnLZY52vMsSpc8D5L02gzXn3/69oue4Rv16iNGOWttIM7/WI0IZV6
	 il730vGNt1cmC74MozXH05deMabu1jQNM5MEGKVE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Thu, 10 Dec 2026 01:57:21 +0300
Subject: [PATCH v2 1/3] efi: earlycon: unmap framebuffer when the console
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
Message-Id: <20261210-efi-earlycon-v2-1-9d66cd4e5d4e@yandex-team.ru>
References: <20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru>
In-Reply-To: <20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru>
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

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/firmware/efi/earlycon.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earlycon.c
index 3d060d59968cf..590578f149a6c 100644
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
@@ -269,6 +269,7 @@ static int __init efi_earlycon_setup(struct earlycon_device *device,
 		efi_earlycon_scroll_up(si);
 
 	device->con->write = efi_earlycon_write;
+	device->con->exit = efi_earlycon_exit;
 	earlycon_console = device->con;
 	return 0;
 }

-- 
2.56.1

