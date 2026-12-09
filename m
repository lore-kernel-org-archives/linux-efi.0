Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851271;
	b=yZLagiqb/lKZ4tN54QnVihoXiX8kbF/kuC16E2VFF4toXvZPTPC8k2AdGjmRUcZvwDcK
	 emqT9O29wyEFg2t0jdCYxeztbJEfBM25xXLOvlSCPV6wnHGYpJwcFZw580Y3TG5zv8BB9
	 CRhQqwMVrmp1HAh3ztP4JVtknNJpd3JB3SxedNPYMCwiDVHGrqgLTIk0gKCoxazdBJeZ6
	 XWSiv+ZS71lg/FYTu7CfZnlwtq/a7c1Y9To3tAeCoJs85c7/T0OexRWHIUdDxBfHChkmC
	 2FS+jWRkxOMtC5q6tjcE3Xbs6McNxAQhBMteCPhSvG9dztYELcs6G1nrk3U0KGL6r0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851271;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=TEkrfXMsEaX3bCXjibRtpifGJ07ScP8FlkxA5dRxJkk=;
	b=efcEZKDS27m4AQmQzw3jPiTC4GCwjbaBRNnUcnhK41fa8pRoxdYqTqwsz0zddPdh+sF4
	 ChuUsi0XOy2DmE8OYytSPTUSR86xKPAonb+5LMg8B4YI3C+etEVr76m8vuB7K/Et6hMcz
	 mAEVdJqF/mlJKs3TlqNBiq4znwbyu0vcCAbMyUj1ZTpspnXkviRgLc1j/+w33dUjgWybB
	 FF4SPSm2YNEW7Ep/9OGnhk7YEz8ohF/YiQhhDtN6D/YY7umsLm5hIImKx/A6BqMrW23bB
	 c8iesTRJpc9DxJ82ASPggkhwchfq8Vvq9M5+9W0tlkIC8YPeWiwx2oSuUrVBYIoWAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WlXvOvCG;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884D9606A31D
	for <linux-efi@vger.kernel.org>; Wed,  9 Dec 2026 21:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WlXvOvCG
DKIM2-Signature:  i=1; m=1; t=1796851268;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWVmaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:B/lJA4mxblvkD9Ul4cw893w6EkFw
   x0GdnGZmlCY7Uk8sXOsWIslwmV/sin1qqcpgIL2TTanEXol+3I9stmh23XsXP7om0elOSypiu9+
   DhsI5HPN1Uuip7SFpihcRVx3fC7noCBfwfaUB1oWfhxuCRPbVqHxiNCxrEfSdnmgV4w7wJHIz3S
   uK2v3hu+tlOzbWd5EPwKVvVSgxTTPU9bTswbOiXJoPYjNeFuLzdHUWqeFyJ7D8u0aD2aqainR8r
   yWbbie25ZEkSlxlKlV7ZPkPsRxcQy/53RbcQTb/E0jsKIDp3Nm4Ftw4jV5aBx5nsXqlDcCQmmj4
   N/Pto2kW3FcDAA==;
Message-Instance:  m=1;
 h=sha256:
   a4d5AxHrxAu/f973WuMxj91bSJzLSZs9jvehpvIMq+I=:
   DqXj5xFAoeAAtFB7L6aHZcHmFxgVSxMwctgLFpXLYB8=,
  sha512:
   R98VtfqoXm5fQPgVZqFfWENoj1mI+qc+34KgyHqQX5s79HgG30q50EywW+UxqvR+DnRJ9fZRR9zz2QyCUZsBGw==:
   g6nOyJk1MHurZk0jXqG6iahaz9tey8a4Bd8iDXwMNz0l51fGxhHvvr16ptS1vuXJFoDclnOgrsiRZrFl8Rn2UA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796851259; x=1797456059; i=deller@gmx.de;
	bh=TEkrfXMsEaX3bCXjibRtpifGJ07ScP8FlkxA5dRxJkk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=WlXvOvCGGF2vjjYfnWC46cchisRWRWK2NWfi72XGqrw7bxPvuuuXO4F6iXR6NUtv
	 9Gny5hgmjP4T5kihKAM0qMdbx1J9l7fWyATga3noE9tFmHWrIEeqJKZqci9Ped7m9
	 xRMU4PNXcIMX/7OYAT0bLX/KsMRVeu5+/I4kATYpMhBpKJ1C/T619snSZWeZ9XEuy
	 6vhyMXizCC0YFR31l2kCOs7TrPRsthn2ENd6Xru5ChVbVF7/lqPtPdHL2/ikw1zPc
	 I7TlT5mY+hhOKPc3LT1PRagsjeWjJuCXjMy3IigpF8xYpEmnRCGtpo1nf8PWcgH9K
	 ib+JTm0cDHz5Ys6o0A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MQ5rO-1xoYG3259U-00YCTd; Wed, 09
 Dec 2026 22:20:59 +0100
Message-ID: <8ea51ac8-fd8c-4eca-8e8c-05d581839e38@gmx.de>
Date: Wed, 9 Dec 2026 22:20:58 +0100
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
 <f50af535-f2d7-42e3-b106-55022d1c9a31@gmx.de> <86ld5yuw50.fsf@yandex-team.ru>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <86ld5yuw50.fsf@yandex-team.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vHV4+cNma9hVOEBth9RlfGpru7moNm1BkcUNXNuYUYsw0ixJHe9
 tM3jNSxBp9dKUH0VRmKwgdZCuAH3xy93dEy+JMADD8qglqOcg1xUNPEo948lJ8hvXmckFSp
 x02ccrZE/NyClZ3LSPtbAWZ1S+kxqXPVD4xqpCfxRj/TQT3BSvbuLujoN9asjQApXk22OMR
 V0FSDwybQ74p29Pww5TjA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:TVvbKkURF2U=;aZ4jnmZbP3gLEtZ7YxXX15Pdf3H
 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
 rS+Rb6ucn+yM76KsowpySKMD

On 12/9/26 19:00, Mikhail Rudenko wrote:
>=20
> Hi Helger,
> and thanks for looking into this!
>=20
> On 2026-12-09 at 16:13 +01, Helge Deller <deller@gmx.de> wrote:
>=20
>> On 11/25/26 18:03, Mikhail Rudenko wrote:
>>> EFI earlycon currently unmaps its framebuffer at a late initcall only =
if
>>> the boot console has already been unregistered. With keep_bootcon, the
>>> console is still registered at that point, so the mapping is retained.
>>> Move the unmap to the console exit callback. This ties the mapping's
>>> lifetime to the console's lifetime and releases it after console write=
rs
>>> have stopped. Clear the saved console pointer on exit.
>>> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
>>> ---
>>>    drivers/firmware/efi/earlycon.c | 12 +++++++-----
>>>    1 file changed, 7 insertions(+), 5 deletions(-)
>>> diff --git a/drivers/firmware/efi/earlycon.c
>>> b/drivers/firmware/efi/earlycon.c
>>> index 3d060d59968cf..3a6eaf5481f40 100644
>>> --- a/drivers/firmware/efi/earlycon.c
>>> +++ b/drivers/firmware/efi/earlycon.c
>>> @@ -14,7 +14,7 @@
>>>      #include <asm/early_ioremap.h>
>>>    -static const struct console *earlycon_console __initdata;
>>> +static struct console *earlycon_console;
>>>    static const struct font_desc *font;
>>>    static u16 cur_line_y, max_line_y;
>>>    static u32 efi_x_array[1024];
>>> @@ -44,14 +44,15 @@ static int __init efi_earlycon_remap_fb(void)
>>>    }
>>>    early_initcall(efi_earlycon_remap_fb);
>>>    -static int __init efi_earlycon_unmap_fb(void)
>>> +static int efi_earlycon_exit(struct console *con)
>>>    {
>>> -	/* unmap the bootconsole fb unless keep_bootcon left it registered *=
/
>>> -	if (efi_fb && !console_is_registered(earlycon_console))
>>> +	if (efi_fb) {
>>>    		memunmap(efi_fb);
>>> +		efi_fb =3D NULL;
>>> +	}
>>> +	WRITE_ONCE(earlycon_console, NULL);
>>
>> Why are you using WRITE_ONCE() and READ_ONCE() to access earlycon_conso=
le?
>> It's a native pointer, so normal read/write should be sufficient, or am=
 I missing something?
>=20
> Well, it's a piece of global mutable state not protected by locking, so
> READ_ONCE()/WRITE_ONCE() justs make this intent clear. For example,
> efi_earlycon_unregister() may be called multiple times from different
> drivers, one of them eventually calling efi_earlycon_exit().

Yes, but READ_ONCE() does not provide any better locking either, since
it's just a 4 (or 8-byte) "unsigned long" type variable (actually pointer)
which is read/written by assembly anyway once in one asm statement.
So, in this case I don't see any benefits of using READ/WRITE_ONCE().
 =20
> But looking at it again, we could just skip `WRITE_ONCE(earlycon_console=
,
> NULL)` part, so earlycon_console will be constant after
> efi_earlycon_setup(), and READ_ONCE() is not needed also. This works,
> because struct console for ealrycon is a static object and the pointer
> stays valid after unregister.
>=20
> Also, unregister_console() checks if console is registered and
> unregisters while holding console_mutex, so concurrent
> efi_earlycon_unregister() calls do not result in a race, and
> efi_earlycon_exit() is not called more than once.
>=20
> What do you think? I like it more and would take this path in v2.
Yes, I'm happy to take the v2 series.

Thanks!
Helge
