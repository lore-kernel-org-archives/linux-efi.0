Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829224;
	b=VldWHPYgygGWw86k6ai+hls7vZlFKXi8ZWzY7KA+aMDV5eSHHdd5qaYzgfm+gMZZ83lW
	 je9qkBSwri0CeNLniOk3OSDGadZcs9YY2qeLFFCB4od1NSYvnRwyQ3o0zXgioUCCwSE/6
	 YVCtLj4xLKWS2iQ5jXjDSWCATruseJJxQu3XvBBwhCjH0oQVBD0W56Hsscqr20WhUtF0F
	 k4TnK2E6zc+NnLA/QpR4QGL4SDuBS8IZYIaBfBKQCA2/ESfQUpz/4vq6nVi5ETiNRT83S
	 d02/Y5YzxevFB+4KsCXrAS/eiZF7o07vjwEBd8Wd6bacoX0NiTRqj2Zno3XUf6uLH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829224;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=lJk6i33iPgrkpQLb7vJNsSjX7D92sMNnDhn7MPc5MDc=;
	b=Tqv7zwZkIjhRa+A0g7o/nGx0nixHnFnhQxGmtXMjT1hWHdxSq6d+sEWUPLUkoWXIsJYQ
	 TNCxfXdI2KQCETYR58bYOLnyrF4VAT7HLdC6CUwcRW2EmDc517hKwzYDKOdaBKbm6M7HH
	 2odFCcPYuJepUQ3kUztRavMEAN0y9C+5A3rtwaZEGHt4mSk5k3GR3W/FRzAJWuRMYYvaF
	 94WuK7EJprnnbTsoeDDTuXlyVwQ9YqU9n14PRjbFP22lrwOeKK+HuTtNFGxxCBU7wXqRj
	 ocrU7GzGJQtPR/RW49+xo5dMuXE6Z9Rjk0sTyBsVGjDXM+VY97h8ksu+VOgsgSnn0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kY5vDjaL;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D99606A31D
	for <linux-efi@vger.kernel.org>; Wed,  9 Dec 2026 15:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kY5vDjaL
DKIM2-Signature:  i=1; m=1; t=1796829221;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWVmaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:TA98I3bGboXuSqWqQ4QbG4pJKebq
   2dUxSvuQ5+aHwP06CiVH8WbHJhAhFMgiWGGdqFELm1v2PuECRTHcLS9XOAvsDllA3s7F9rrDpZU
   DRVAXtYj1IVmgHxxc8y1C32Wgs/wjTzoVH9CRxZ9Sc0rXbwTc8+lfUjE6X0HdLURbcZv7hcaqsC
   X45Sz2DRi4tm0WUvb82pyj/fYa85cRWm0CfA9BtppSvQdh/tsJOVvcxLxzebz04E6t//bpSCFt9
   HpT0UQYTcxrJh3D2fPQGyD/IuwckGGVy1z1CBSbb0I+RLJY7wAtEFQUPi9ae6l76wbXkKTwbVGd
   6OxeJVpoby2oCw==;
Message-Instance:  m=1;
 h=sha256:
   QpqZIN5L/e3bcnxssxk0ly/vioZqjZw7I4QwbtTo3Qo=:
   fa0XjEhqsBWKt40ahUS6Ns9bDK9TiAHsa1950N9FC0A=,
  sha512:
   /HHwBmzs7khJdZeDYV5Ju3Y2lBZqaP1anqfe3pARanT+vBqf61daUdzkTqX+zrHXntD3ougCEIsL6wZuY510Uw==:
   Xk19i/UaJtCIGbAsrWd1EzmBqxyzjrfYiM0a0fqjLkZmashkjmudnG5gu06b+cb/Yd3auygiAeeTYVFUnIDB3A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796829210; x=1797434010; i=deller@gmx.de;
	bh=lJk6i33iPgrkpQLb7vJNsSjX7D92sMNnDhn7MPc5MDc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kY5vDjaLbC2POE5csYGWj6UXsYB3+Xs71ZKnCYgEmavKE0inqGZKFUQrdlJO2Rm/
	 E+PfudpEMq4KLluhsyKt8OxtHvu36POxc4LHASd9GEflO4bFWnprQoeHAmTJ1wYjY
	 9JcGzQp7C0+wfhTEBwwnoZMdQuvUqwvrp+pRgvBc3PaZNuGO8CKk7t04qnwCqfqa+
	 TYjCeH7Hl02upqzqOtQFs/evpNKdnnLqtIZbLbbSSa1k/xEKfX/y/ZpNWSnQvszL3
	 ncon0H5l9OrH7NnmPJdGGy5PYR7ssj7K8pDSNO31fbLvtgEnx4FccJ7YcuWEsNSe/
	 YT2VRUi+N1xORs8v/w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mulm5-1ySSJF1Lxj-013i9K; Wed, 09
 Dec 2026 16:13:30 +0100
Message-ID: <f50af535-f2d7-42e3-b106-55022d1c9a31@gmx.de>
Date: Wed, 9 Dec 2026 16:13:27 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] efi: earlycon: unmap framebuffer when the console is
 unregistered
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
References: <20261125-efi-earlycon-v1-0-49ac2c0a430b@yandex-team.ru>
 <20261125-efi-earlycon-v1-1-49ac2c0a430b@yandex-team.ru>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261125-efi-earlycon-v1-1-49ac2c0a430b@yandex-team.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Zlk56TuhAgxFZIEDSqqpakrLAkQhAObJ/8N8y+Gc6/05mzihPBn
 YzR1+zj/frjN/INK7kvjghULr7sY+agG5b6jyIK1aYFWgZlFpFm9RbilB0TAPQN4GGxEfrw
 yPsr/KaHkkygldO1hvOlbCuRVv6xV2JHmHragW2GOPJnil6pupqZyfIwOr1l6pA0shLtOp1
 N7qKxl5LwMqSmknnuN1Fw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WIYj4I3qjlM=;E+nNkdMLevvZY34il8RzDG7oiik
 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
 3WajBf6IYETuXCZI9ozqR3fN

On 11/25/26 18:03, Mikhail Rudenko wrote:
> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>=20
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped. Clear the saved console pointer on exit.
>=20
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---
>   drivers/firmware/efi/earlycon.c | 12 +++++++-----
>   1 file changed, 7 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/earl=
ycon.c
> index 3d060d59968cf..3a6eaf5481f40 100644
> --- a/drivers/firmware/efi/earlycon.c
> +++ b/drivers/firmware/efi/earlycon.c
> @@ -14,7 +14,7 @@
>  =20
>   #include <asm/early_ioremap.h>
>  =20
> -static const struct console *earlycon_console __initdata;
> +static struct console *earlycon_console;
>   static const struct font_desc *font;
>   static u16 cur_line_y, max_line_y;
>   static u32 efi_x_array[1024];
> @@ -44,14 +44,15 @@ static int __init efi_earlycon_remap_fb(void)
>   }
>   early_initcall(efi_earlycon_remap_fb);
>  =20
> -static int __init efi_earlycon_unmap_fb(void)
> +static int efi_earlycon_exit(struct console *con)
>   {
> -	/* unmap the bootconsole fb unless keep_bootcon left it registered */
> -	if (efi_fb && !console_is_registered(earlycon_console))
> +	if (efi_fb) {
>   		memunmap(efi_fb);
> +		efi_fb =3D NULL;
> +	}
> +	WRITE_ONCE(earlycon_console, NULL);

Why are you using WRITE_ONCE() and READ_ONCE() to access earlycon_console?
It's a native pointer, so normal read/write should be sufficient, or am I =
missing something?

Helge


