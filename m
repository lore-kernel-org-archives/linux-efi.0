Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842205;
	b=YDd11oRi666kL5vxOHG1oy8oEjeTmGuoMXsmJwgRuPwsjmRgKCxWgJunIFtrrmeT8RFG
	 Oe6eCEH17dnBNIu8EEXXSsWGifWml4RFspF1auesSKntqEOmtCqORH+xkFkHXqUDCJ4Cb
	 +sUl7oh4PisSWBHM0eJqUCqV8I7smvRTCZX7sPxWXl911ZvzNICnH2wL1kDsUjlERanu2
	 XvHpGQ3kGrpYFGjtzEkqfnxnLV8s0ri2jcNuNAndIq2l1IDSoWyv1ucll6EjB/BXRKxCO
	 6d/dZmyCnyP8r6gcK5DTJboOXVwALxTV37v7JqJzyK58RB4rClALoEFUIqkGcILz5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842205;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=kp8YNk2EzFmdQzlvRdZ6rtgDiwJfaj4Om8fNJaZ3hRo=;
	b=D6G7yq2zsKshcToW5RIR2NBpR7xQboOZhQZprjVdcehnkwcMvFhiyivNfZO3oiZog5qK
	 uB9v1TQRipxwRRnRaEzwfEa2o5tyPkUw5y8y9I0H1NC81594chs2Gjxag9Tjm+FyJXTcP
	 aPULBSbtrnJ6G9zhXFEwXlIbOpw8UPMHk6oq2qA97lgP5MS1SpSYM5caYpu5umsykvFfN
	 aAK1du6MUgYExjCmFrL3DujSRx8a4ImxiD0HZhZGT3sfPY/m8eXtkNM5eRdRcxTRpuYrJ
	 aUZcYHouMUrrOTvFeVt8sD4IpXnO4YDp/agfi+LKWK91WRZmexyf6/Esmfy/li9GOwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=aKu3gpTX;
	arc=none smtp.remote-ip=178.154.239.72
Received: from forwardcorp1a.mail.yandex.net (forwardcorp1a.mail.yandex.net [178.154.239.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54681606A329;
	Wed,  9 Dec 2026 18:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54681606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=aKu3gpTX
Received: from mail-nwsmtp-smtp-corp-main-66 (mail-nwsmtp-smtp-corp-main-66.yp-c.yandex.net)
	by forwardcorp1a.mail.yandex.net (postfix) with ESMTPS id 4FBCCC0219;
	Wed, 09 Dec 2026 21:49:55 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-66 with ESMTPSA id snX14J0XtmI0-5Loj91uR;
	Wed, 09 Dec 2026 21:49:54 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796842194;
	bh=kp8YNk2EzFmdQzlvRdZ6rtgDiwJfaj4Om8fNJaZ3hRo=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=aKu3gpTX09FJnFU6YKglMLEWdVIAxwjZBkoFL2mNF23QxCDhJ/1fGAV5r9h4L57/I
	 diFQNxaGkUJw8qEdv6gAMNSpANc61wm1wpXkovjmV/07ZV+uFOwdN4f+xnpaG3P+Ei
	 2iiwKaeKMU+8JhHaHQSy9Gc/6AxeKnfkD+lKObOE=
Authentication-Results: mail-nwsmtp-smtp-corp-main-66; dkim=pass header.i=@yandex-team.ru
References: <20261125-efi-earlycon-v1-0-49ac2c0a430b@yandex-team.ru>
 <20261125-efi-earlycon-v1-1-49ac2c0a430b@yandex-team.ru>
 <f50af535-f2d7-42e3-b106-55022d1c9a31@gmx.de>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: Helge Deller <deller@gmx.de>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
Subject: Re: [PATCH 1/3] efi: earlycon: unmap framebuffer when the console
 is unregistered
Date: Wed, 09 Dec 2026 21:00:09 +0300
In-reply-to: <f50af535-f2d7-42e3-b106-55022d1c9a31@gmx.de>
Message-ID: <86ld5yuw50.fsf@yandex-team.ru>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Hi Helger,
and thanks for looking into this!

On 2026-12-09 at 16:13 +01, Helge Deller <deller@gmx.de> wrote:

> On 11/25/26 18:03, Mikhail Rudenko wrote:
>> EFI earlycon currently unmaps its framebuffer at a late initcall only if
>> the boot console has already been unregistered. With keep_bootcon, the
>> console is still registered at that point, so the mapping is retained.
>> Move the unmap to the console exit callback. This ties the mapping's
>> lifetime to the console's lifetime and releases it after console writers
>> have stopped. Clear the saved console pointer on exit.
>> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
>> ---
>>   drivers/firmware/efi/earlycon.c | 12 +++++++-----
>>   1 file changed, 7 insertions(+), 5 deletions(-)
>> diff --git a/drivers/firmware/efi/earlycon.c
>> b/drivers/firmware/efi/earlycon.c
>> index 3d060d59968cf..3a6eaf5481f40 100644
>> --- a/drivers/firmware/efi/earlycon.c
>> +++ b/drivers/firmware/efi/earlycon.c
>> @@ -14,7 +14,7 @@
>>     #include <asm/early_ioremap.h>
>>   -static const struct console *earlycon_console __initdata;
>> +static struct console *earlycon_console;
>>   static const struct font_desc *font;
>>   static u16 cur_line_y, max_line_y;
>>   static u32 efi_x_array[1024];
>> @@ -44,14 +44,15 @@ static int __init efi_earlycon_remap_fb(void)
>>   }
>>   early_initcall(efi_earlycon_remap_fb);
>>   -static int __init efi_earlycon_unmap_fb(void)
>> +static int efi_earlycon_exit(struct console *con)
>>   {
>> -	/* unmap the bootconsole fb unless keep_bootcon left it registered */
>> -	if (efi_fb && !console_is_registered(earlycon_console))
>> +	if (efi_fb) {
>>   		memunmap(efi_fb);
>> +		efi_fb = NULL;
>> +	}
>> +	WRITE_ONCE(earlycon_console, NULL);
>
> Why are you using WRITE_ONCE() and READ_ONCE() to access earlycon_console?
> It's a native pointer, so normal read/write should be sufficient, or am I missing something?

Well, it's a piece of global mutable state not protected by locking, so
READ_ONCE()/WRITE_ONCE() justs make this intent clear. For example,
efi_earlycon_unregister() may be called multiple times from different
drivers, one of them eventually calling efi_earlycon_exit().

But looking at it again, we could just skip `WRITE_ONCE(earlycon_console,
NULL)` part, so earlycon_console will be constant after
efi_earlycon_setup(), and READ_ONCE() is not needed also. This works,
because struct console for ealrycon is a static object and the pointer
stays valid after unregister.

Also, unregister_console() checks if console is registered and
unregisters while holding console_mutex, so concurrent
efi_earlycon_unregister() calls do not result in a race, and
efi_earlycon_exit() is not called more than once.

What do you think? I like it more and would take this path in v2.

> Helge

--
Best regards,
Mikhail Rudenko
