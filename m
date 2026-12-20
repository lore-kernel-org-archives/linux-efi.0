Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755826;
	b=OCp/sG6kjJbxheoYXBu3ZMvDV9xuvq99RDD8ePweRv6jF3n8ttoyvi1F95FHY+JbjRTC
	 tZ27b5Z9iHMnMBLAVdXyrLWMKXZyyxcvmQmfWQiL7IfusBsaPBRHc+vs6aDCWLPH4PQg3
	 mvvX2Y3j+GsJw6GNFEB46w2wAfvju4HYCHXsisZSDtYchuB43CPQK/p2e+5FmuDPndKsp
	 Owo3h1HIjomHkMdHSwDZXNC9ifwT4CD2tAKvRLJKHQXCRwpmUoruZGPHoDW0g29Dm+Ma5
	 nBSO6EEiulQF576tlBkjwA2eXrcc4VksN0B4Ijg+PC6czwqs7lGhOmWfDyFutrVwbBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
	b=bnF+FtukzUyW7EVY5ag6kzEod0M2pY5dnEDI0cyA4oX6TpjKJ1Y3/N8JkVIOfocxDKTJ
	 NJ7JdCua0DuMNEan9gIDhfW8E3p0DnVbv/jKXOeR8d0ghrLhD5ggjXJJfkFJrP0AXyYRL
	 rUaZp1ZrKXznXHQFmr6UOr8nd6gpcfYTDcH9gtbSUmMXpYTIyxacbYFYghZGzW/LANwf8
	 qYvG2t00WANL+wsiwJInkq49Nni/vreOa6c1B4OUu5M6Ww9V4xV+NqrtgLaAaty/x32Bd
	 HDeWFqvTLzWhCK9x+yKhdMIrPPtFzHQVsHhdEO87gjPTnXwfSI82ragfoiLueM1/OJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E4C606A325
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 08:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E4C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso8583407b3.1
        for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 00:37:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797755825; cv=none;
        d=google.com; s=arc-20260327;
        b=clekYwB4ozFWe9I4hfqo+fxNd1/j/gPYl+uX+bKMZSet+T5P/ymB9SiP3UqUr8WAFu
         Pr5MFtD0Ko52Uz3z1ulqWIuVOepuXy07c0j06/IG2YPcCRtr2d9ocJMkpCoaZBfcn5m/
         Rj9AWeUEq4KN5ecJCoWIE3q/u9x/T68jpIiUGwyhpkmLnKduqLix+D0ulloZc1uw86vf
         7/EcZEhb4wJGwNs7uVh0ess2HYI/MWq4+aKmFIHL3x0tXXlquWpY7UEh/Qx8MnGZlAxr
         g9TvnjhKWb+lE8p2ESBYzOWNfMaN6tOIQu1xJ4Pe17tKgMr6JzjF9HaXBcM1GYx81Svg
         3oCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        fh=XT6RMm7YZocjUvKdNDapp4cZn7/oW+F3RMFeuQN/h9w=;
        b=HU4qh8oZ81yszB3QVsi8vpwjgWM4o8VYIIiBWLzpjMHaeW7i/tS950J29H4nk18SGi
         pW8BRw7q2weTpdOu5ubjhY8FCTvRCnl/ipm0TOJf/2lC15lMzfp+yQxzQPgHsfZ8aXQX
         CGVlHMs6jroPkCAEgjXLjas/CisWdfOrHdfP91c2ARIbe+rJInwKdmLOhUOiDzqYrU3K
         CHDC+CxJgghJ3cRhIZhnVHJFhIQkUeLrYqgCKycTzXjiLBJ4XutWmpluB6jO092mVNBy
         i4NAYBDD9cTEfx8p3Kweskp2CiJSwvRFbcd1n3j6ZJSUhM/G0ccAgKNpUJBdXJsR2Adw
         bl3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755825; x=1798360625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=Pw4OjSu2WdRvxY8B+AIPkUONJsrQaCvZu741WzpeRAXRgHAOUZv8wVVPXcBMUFeHCR
         alNmhrkn8EaIhtGjX0WNSanxaOL+l1kQuojE1rrWiRIIg/Dqr/W8amSXW1qZvMyt7uQL
         nz5E498Eyfe4sfyTsevzXdtyM0UDpSYOtv9Sj1eiC1Jthh9dksVMECAkEPkZOr0yzV1I
         sh1FDNDWxVBNJm8Cfh8+F/jJkKjZgZ5wosQw+pveDVJVjyZVAH4F7Wjg6xO4H+7r+TF5
         /jJbmZKe8eYO9c1ghpkN3qFlPvtQmtWcEsgSF1IZhztVIJM9mCBEnfJ4xmX0PaciJp+9
         f8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755825; x=1798360625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=eKQAoqUONcM0bEqAFskNMPi3GWk16pXtBwhZNYpmJkYeV+o+84s+zPWeZJkPq7UUIt
         nplEksP6aDC4aDnOBOhUpjEf4DnyyPTPlN19qJtCjSeIgQ6LiZ5q3Y5rWEY0Oiq9hRc7
         z1IOkWXILgxbavBYThidrylFxLCyFrt290M+Sd1qF7c0n2QCV8PibPHGi5/jllj+NQaC
         ZEjzvdVnaMgl2Dfhbm6ya0UnCv49NLEwWQRx+uX1uQC/uO8s2bj8jjB3nF74v7Mdp2pM
         0wjp15+SmuhCYFsWoCgEJrl20Ku6MaYq9TwFDVpQBHea7qWO1j8W14WqyXSuwKudoTcy
         RvJA==
X-Forwarded-Encrypted: i=1; AL+hErHFNHDKMOLReAgtDZjl04soOoiOYQmlsMG73dD4o76fTV0qp0wLMEpjXGEHeQJfoKf7FsVOXl8vob4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJDVJnhnqRS3QR4ZNtmLl2ZF5dmwYJsN4Lw8ZmIe+6XizT41sl
	P0xu1gWXqhs6it7AVDJF9i6WIj2comk9xLR8ImklNwbw9yH5mrl7+4F+HMooQYWn7YwoVLj3Unn
	oqV8CX28syYnfK+7vD2ONHFb/bjtyqes=
X-Gm-Gg: AZFdTZf8SwGofxGfHBnWG5qcAvNov4Rkxz9MgRlLElPcPf7FO73Xf5KEeuhDFFD5B9j
	RsTtdfLuaRJTi+rYYIuGkUFcUdyCgdxwrPgEdzm88U5rdOV4sbmZtXgCnQQXFe6nnwQknWaoNK4
	dnSCrfaaqwJqMOk61hArd1szHgQXpi6bH0pwths5xLPptlRyLHBPog9g7rU2FlxSJsY9kcOW9vc
	h8q/t9B+bUeG8UDbQd52Nmeupj9R3L+yIGRoX1lweejNdHTAm7vVjieRDCGb5yOddVjuUQ8cqAX
	Vss9EGz4/n2Nt+VA7nTcX065LNas9MSEQcqadPtYPwE4dxWp7DV7V0oPAeKLgMSLi+w2BT/yBwd
	rY7Wk1awdsYmpi/HWaRH01HhfJUt1LZf6euxPSd0wmaXFP7i6V6lzydURNkw=
X-Received: by 2002:a05:690c:c95:b0:8b8:dfa9:50bd with SMTP id
 00721157ae682-8b8e3395bbemr14416867b3.33.1797755824658; Sun, 20 Dec 2026
 00:37:04 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082233.735061-1-l1za0.sec@gmail.com> <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
 <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com> <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
In-Reply-To: <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 16:36:53 +0800
X-Gm-Features: Aa3M54qCqRGRNybGs5zWZVmSnT-JdRY9I-gshfXHOj2cj3W1g1cjYtlzF54QRrI
Message-ID: <CAAwbnpeQ1_UVcx6EMko551hnESmTJy-FFxioa+hJ7e9AJ5qZ5Q@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 4:22=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sun, 20 Dec 2026, at 08:27, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org=
> wrote:
> >>
> >>
> >>
> >> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> >> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >> >
> >> > Setting ratelimit flags after every rejected request clears the inte=
rnal
> >> > initialization flag and replenishes the budget on the next call. Set=
 the
> >> > message flag in the initializer to preserve the active rate window.
> >> >
> >> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> >> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> >> > Cc: stable@vger.kernel.org
> >> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> Queued up in efi/next, thanks.
> >>
> >> > ---
> >> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> >> > --- a/fs/efivarfs/super.c
> >> > +++ b/fs/efivarfs/super.c
> >> > @@ -96,12 +96,13 @@
> >> >       storage_space =3D remaining_space =3D 0;
> >> >       if (!sfi->mount_opts.nostatfs &&
> >> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_=
INFO)) {
> >> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> >> > +             static struct ratelimit_state _rs =3D
> >> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> >> > +                                                RATELIMIT_MSG_ON_RE=
LEASE);
> >> >               static u64 storage, remaining;
> >> >               static DEFINE_SPINLOCK(lock);
> >> >
> >> >               if (!__ratelimit(&_rs)) {
> >> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_REL=
EASE);
> >> >
> >> >                       spin_lock(&lock);
> >> >                       storage_space =3D storage;
> >> >
> >> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> >> > --
> >> > 2.43.0
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
> >
>
> How so? ratelimit_set_flags() does clear the RATELIMIT_INITIALIZED flag, =
which
> should not happen, right?

You're right. But I have only analyzed this issue theoretically and
haven't tested it yet.
I'll follow up once I have implemented and tested a PoC.

Thanks for your feedback.
