Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857073;
	b=YU77FekQi92WWREaTKV44GhveOcB3gQwTRWSvqT1ArOZOpXXfsyczgwX8IEaXPcwK+7u
	 HAANNOxS2YJ3uI/HR4H4tSOpsI8J+MGpsTEwAZbk38qtfSxLSqNuYBE09lNCcBneC1Sda
	 LrYtZuCPQs6XqqwiTegA4vfXcUNwC2wBfKkHzvCugWEN0RFjF2RCHYuZ1q2bz4IQ5iCjY
	 guc4I8q5ssnSBUBN4kerJwwVI96R2NPzeMrtupQNoSaA1YKgudZY7IYOcrmZzApWtTqAK
	 lIGfb1rG08p4v8i2pk8DE03Y+nEsCkL2T6Ks/wXLaNqi/kuxMYb61PJ/oY16IX9cJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857073;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NkR9n/etaKFCMJ6Pi6jmXSKSH8LlpkG7xDQHZA7X/Z4=;
	b=Ji7f3ZsSGRAU6ZCiDnqLSkBbEvVSxtLmvfQvMvLyJ1xzZ4Q8qanFfdpB9X9nT1/s+VAX
	 eIMbZLupJQ+yc5c7XLkYrvM16aed2R9IbM7wrk8cX2LDtr1tsFThKIQQQ6HLnWqki7FIO
	 kODA+RRjgjbCkxGnzqMAwWCma447pK6CoyLhiwjd+ZXJ4Idme9EqNHSajdKV+PxUUa+fT
	 KXvrLKiaEgD9hUSbOIVvdj2d/oSjJjP1ijmLUM2SwKTZkjqm1ioYUImmAy1z/4PZ5dJLw
	 C6pRQnRkvU3OrLBdhQ/QWrYiMWVLy3XVN27mZNVZ4exg8pONWt8E7ZTH59HTfAa/HBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=xJmb4PXU;
	arc=none smtp.remote-ip=178.154.239.200
Received: from forwardcorp1d.mail.yandex.net (forwardcorp1d.mail.yandex.net [178.154.239.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E31606A31A;
	Wed,  9 Dec 2026 22:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=xJmb4PXU
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 6A2EA80FBB;
	Thu, 10 Dec 2026 01:57:41 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id bvbwd51WXmI0-7L13djRR;
	Thu, 10 Dec 2026 01:57:40 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796857060;
	bh=NkR9n/etaKFCMJ6Pi6jmXSKSH8LlpkG7xDQHZA7X/Z4=;
	h=Cc:To:Message-Id:Date:Subject:From;
	b=xJmb4PXUvjIPjKNLuGo+VsGZXU2+BzzIwwd76S5lLEw4hBQKJ16lJoRGbfGMxbsEy
	 r5Jbr1ZpS8hkmRQ00vNCYxqhCc8DykJxKSRUS2nTTzXPnwLYP0gBkWgNMY3zxgKnPV
	 5zphDWw7jTb3M8MtfjS677ccVxQwm+5pytiFZo74=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH v2 0/3] Implement handoff for EFI earlycon
Date: Thu, 10 Dec 2026 01:57:20 +0300
Message-Id: <20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBREf4Xctde0pRh15X8YFn1cpUZb0gKBk
 P67BdcuT2bmzAqJoqME12qFSJNLLvgC4lCB6ZR/EjpbGAQTJ85Fg/RwSCq+FxM8NtxYqUnS2dZ
 QJn0s8bzr7u2P06hfZIbNsTU6l4YQl/1v4lvvj3riyFBelBGGKVkzfVuUtzTjQOpzjCO0Oecv+
 Ol/5L8AAAA=
X-Change-ID: 20261125-efi-earlycon-51cd4be4e8d3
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

This small series aims at making EFI earlycon a better debugging
tool. Currently, when earlycon=efifb us requested, there are two
options. (1) By default, earlycon is unregistered as soon as real
console comes up, before devices init. Sometimes, "real" device is VT
with dummycon, resulting in no console output untile framebuffer/drm
console takes over. (2) When keep_bootcon option is used, earlycon
never unregisters. This solves the issue of (1), but results in
display corruption when both EFI earlycon and framebuffer/drm drivers
write to the same aperture.

The approach here is to take the best from (1) and (2): EFI earlycon
unregisters exactly when the frambuffer/drm driver claims
aperture. This new behavior is gated with 'earlycon=efifb,handoff'
option, so the default case does not change.

Patch 1 aligns EFI earlycon framebuffer unmapping time with actual
console unregistration.

Patch 2 moves aperture ackquisition in efifb and simplefb before
mapping the framebuffer. Also it moves resource size checks before
aperture ackquisition in simpledrm.

Finally, patch 3 implements "handoff" option for efifb, and wires
conditional EFI earlycon unregistration to
devm_aperture_acquire_for_platform_device(),
aperture_remove_conflicting_devices() and
aperture_remove_conflicting_pci_devices().

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
Changes in v2:
- do not set earlycon_console=NULL in efi_earlycon_exit()
- remove now unneeded READ_ONCE/WRITE_ONCE
- adjust Patch 1 description
- Link to v1: https://patch.msgid.link/20261125-efi-earlycon-v1-0-49ac2c0a430b@yandex-team.ru

---
Mikhail Rudenko (3):
      efi: earlycon: unmap framebuffer when the console is unregistered
      video: acquire firmware framebuffer apertures before mapping
      video: aperture: hand off EFI earlycon on aperture ackquisition

 Documentation/admin-guide/kernel-parameters.txt |  5 ++-
 drivers/firmware/efi/earlycon.c                 | 46 +++++++++++++++++++++----
 drivers/gpu/drm/sysfb/simpledrm.c               | 28 +++++++--------
 drivers/video/aperture.c                        | 13 ++++++-
 drivers/video/fbdev/efifb.c                     | 12 ++++---
 drivers/video/fbdev/simplefb.c                  | 11 +++---
 include/linux/efi.h                             |  7 ++++
 7 files changed, 90 insertions(+), 32 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261125-efi-earlycon-51cd4be4e8d3

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

