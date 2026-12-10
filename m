Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924495;
	b=kegWpP9V5pmsPrtyOD3/nb0fT0NFBWH/51LEGcKXl1VZYB7L3icve3UKaj0AqKH6u2Xo
	 b1ny8y24H2RL4iprO9xWOnPA6YohyBsjJvNyA1m47A4XyvnHFijWSNmZZ18riYb1G6s0k
	 1N5/qHWZWP9e3xfu31dpZayKyvEEuXwW0+JpXs/0CK880J4MQx/s22qRFKmGQP7Smtsv0
	 H1E1C6EUFs5dAmIq/6xr9oT4ketdViH3bylu9ZD1mBCf9NQj81jZX1rscAW7MGhS2O/Fm
	 i8eSu2smCTctb6E36nOgTlQ1wq6U6b1E7HhVDZTEhBw++XbH+iIzvtO6t5Hm3WAi8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924495;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JcZfg3SFUjmNJuk6ZNLWheB8xBrbD4RxDnV5DBeWFyg=;
	b=vXAmUXoyDzyTrLAhD0xT8Sm3GsmAAvLWZ0X8aUFOBaXImxaqUvbqhR7ItoRqZ9Dhss8Z
	 CgxMOo+6jWyCLMh6PMmV5AbsBjlF3K2z7tmWzsPtyZyNy3rB/GEU4XnRkYumQjyCTx6li
	 tFN1ZwDrd1CpecyvQv85XD3UH7ZwQx+m7yscHDW/vkC+hq5a4i0y9+oa/5Gc57u3jnijn
	 Yb6WWQbMB6S2eJKQZWuUnSc+SwX62cmHTzokWNxltoLH37q59gY75XiAkkpAWfvENVp9B
	 PzUrDejlyqWFrIfMUowq3/7pwdwmrTxE0/2cChu7WFaP3yC1E4C1+G80UC2IZbp72wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=jIgKKIcn;
	arc=none smtp.remote-ip=93.77.172.4
Received: from forwardcorp1e.mail.yandex.net (forwardcorp1e.mail.yandex.net [93.77.172.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB505606A690;
	Thu, 10 Dec 2026 17:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB505606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=jIgKKIcn
Received: from mail-nwsmtp-smtp-corp-main-66 (mail-nwsmtp-smtp-corp-main-66.yp-c.yandex.net)
	by forwardcorp1e.mail.yandex.net (postfix) with ESMTPS id 0B7DB1002EB;
	Thu, 10 Dec 2026 20:41:25 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-66 with ESMTPSA id JfXLnW1Xva60-nGT0Jd16;
	Thu, 10 Dec 2026 20:41:24 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796924484;
	bh=JcZfg3SFUjmNJuk6ZNLWheB8xBrbD4RxDnV5DBeWFyg=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=jIgKKIcnjEOOkIHQrWVnVvAodt7bU7EpZk5SiNPFt5eT/0bs2s9mhGd2cnwoioRrJ
	 8lMpwKNOV98x6/cuDAECwmVePL4+QK1gqm5LYpnfDYixSBp7p8RJ5UU9ttdPRYjfLK
	 oDuAs4oXEyhYeXb+3xZ15ScrwY2z2FWXVkUo05uM=
Authentication-Results: mail-nwsmtp-smtp-corp-main-66; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Thu, 10 Dec 2026 20:41:10 +0300
Subject: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the console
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
Message-Id: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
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

