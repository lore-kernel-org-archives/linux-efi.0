Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751633;
	b=bqOl1LdFfl0mqh9QI6xWCnmhUBV6ZlLmzEmeIxphpoNytZZELd3OOiRY+cVDOg+EfEWF
	 TJ0qnm6mEVmZPQVIVoatULcVW3U0E2MkyG/nnFenNfX1jkStw5e0Ys+Rxuqvt6gxUd9ca
	 PE+duYhWf5gV+K7Tmzk3HBIogiCS8DpxYVzk8/YigutGkDgHcZxsYv2d/bs1fy8RBExlm
	 FtaSzyt/S4SWJtE+Ovn5NNtEX/W35+GVXc3AUnZnMB97QCK66WiUgSg9Vtsd4RmtOz8dA
	 BySmS3Nk3OVB6A1dIvf3yy0lqLMtfBWeEhy9bijEUv0pV/QO7+1vy3n4DUYig/YumOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
	b=pZ2w/A6PG5xJJSg/SdpX5TGlgwnUGxcqvWR1g96Gh/rAvWKGvZkX/PJLB/E5/4Wr5+gI
	 tk16HHvFfzIX7fs2pAdBlumKmSqKBc7NoZxp2fqbTfyeN0p/Jb8t45U+x/PAmxJi7uNrf
	 VJqAhDlb7jQe6bag2IuJpXFa8+ess5NPvFk2lxdjJrCKdJFwrLzzi1CqrSr2Nwr3j5yIX
	 /Fy+dD/TwtqAaH/y3tWES7EK0gjI6Ec/9we3Pcy1/UtFFs18LtSSULGAS4KBCBQ9AmK6H
	 yfZNgYokY6ZrEEso3y6z2vrCp5y7ZljRL9HTuGIa7abapW8pnBgeemLsWTxGNei5XSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tFHk9/MU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E04606A334
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 07:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E04606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFHk9/MU
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7996537b3.0
        for <linux-efi@vger.kernel.org>; Sat, 19 Dec 2026 23:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751632; cv=none;
        d=google.com; s=arc-20260327;
        b=qeAIlIDUBzDYLG6J3crQX0OYXtLshoCzuL754PbEpucGKqk1Aj/aUBlzpRGJl7dzCi
         ujifuRZxSPytwHkSLTxmdtuBOoDdFsYImWoWAzIGLiqM0iQzoiXt+7NjFvWQchnmg0bn
         l/JDbJnw+XKsQJ08LPGkvUX8inmI/zEyI0BNS8yh/C57akoLz4DIBTvKawVCWD5XcoOT
         MVvEULSzSuVL619xl/BrVBbAv/8NU3Jw4Om42IdbkuuY0IASbc+Zvjt8eXPW1gy8LJlL
         Itzf59Wxh4P5lLFU5OH8rxJOFsC8tRk+rtAyFyyBL8Qk3IYW+Vs/7bfwwp2H7w1sP587
         b48A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        fh=kGkMJs61lMav7jMkrhUSb2Z/dVirbi8+GGQ2BAWufZA=;
        b=kRe7ReYC2f8EfvkOoq82YtKdXR4HnO1sWYoZlIe5PAXdat1bn6PWiyjgzcWG+uZ2rw
         H0SyrrC7Vtfz8zlQY8lmT0AasWRUPpsP1aUJL/MyRdu8di9VzbnqpJSbSmW6BMUwYnLp
         0QRk8YTgKMuWvOUUgBx6ZkQ7+2lcSN8sG7ePBRfhWItkP7LVNkMr/9DCxE+qNOc19Yor
         bURXLpmARvu1zPAxXjIKEl6JSlsSITLpFsg8q37YpZczEkm6hW8k5poFDrW4COsLSCmB
         a0VL+zGyheqNgWKpcNFIp6OFNUgDflISeIdEdAk2/plNHnVYJwnGo/iLoNBHw2ZMtdbE
         Cx7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751632; x=1798356432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=tFHk9/MUK2ctkEngWZip71dC5/aNQhhIhk0HMQcbJNcvyz54ah4lW/ScuzahjmXMAg
         6mMOuERSyDw/LCaDYcWMk9DwQZKXDVmkvOTQZG1BOts2Ko563K7WHKRT7YE3ChnJjcPR
         45GexDN49gAgQaRsMuyGQxX0Y1S+qqx0rrV3vRiFGxAcgm4Tw3WMiLXy+o2ZtnOluoZ2
         ko6ceZzhRCUoLHOc8Rflzc7Rk3Fx9kFS/wEjJzhxMM9I4KEknZji5wRjuUaqjETaGTnc
         bjkK4nz5Yj2HjfDaPtjJSq6xusyfJKqq20oxNaCFmz9vnN4V6Poq/GOLGo74ThPoKE2v
         Snyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751632; x=1798356432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=dPR12oOEnTlGL3BXM/l/sKAusWxJfLAAF8JI53mO+2McmI6kcvZamFlQ5BX9exufB6
         x+z67cy4LXEb8PmovTw+VejFQUhTgFocguaWLCTtsuaYVV6EWN81oIURYIoTg2hs07wr
         zU2IZmlH0jI/LM9xbIbKLuLY6wZmRhHWLrOantUMR1rsvOUvb8DEWAiriXP+QJh80+sE
         xSp0Rsvawx4uMmPIMI/ouDXptIBtbjR/tAdICiimomu9U4sMMMhNCcuu2oc7ao93LO0D
         C+6rNOvlbU04qGMXNP18BdsNsBKCFiueEKKoruKwfP80lpnQ0VgpiI1wzOvuNRYTqcEo
         RI7Q==
X-Forwarded-Encrypted: i=1; AL+hErGvOfgkLHMiSwsLnZdI36uA3kvbe1M8e5Fs7s6SG5by8lo5wVGoTqoyos217FhFAUTuh3joQn0RAHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU7/IjD2OtuY3eQXp476+iv/XPnA6rtyE8dZAT9YEEVpho4BmV
	oKPQBdFYYXKlSut9iRxDkoAgJVM4IXNE5e3zD5JCFW0uyibyZBjA9j2o2Jqy1mKPzJm38DcUGRR
	gU+sjWSaGg0PXsVX4L1cmwWKAngvEB2k=
X-Gm-Gg: AZFdTZfXCLqHvTgxaQ+L8EJN/KXHulZ75+KTF3n8MDBD0en+IedX/xZ8ynyKy//PEcO
	V5+R50w1AVkNE9L7N4F6fAAE1+8V0OQaOSkS573EIrTkG4jLxvjEWTL40Cz0fCCpFI2Iy0g9cjU
	g7FaNyN011njC9X/PnPGulpmzmgcqOWETjxDT7imofOcBKiI/OUgXdRdE8F56ppbGThBdoGbYQg
	hLzxC6lfbz/Odgs6orQpn+fzkou+WEbinDL08Xd/+Jefvb8wZM+dDODvi16VUj7/UP7MaYDaYBX
	ZeloUlScX3ShZ4qo7YsufaQ0MCd/1GuTYYeJqPzWFNuEc08ObQQzJ4abYcMO/kPQs6mcqoGLW4J
	TZkNt++kdGCMVBeDJSj370BWO+tbMbpOLC8WWhl2GVx+62fk5qt0AHZJKNoc=
X-Received: by 2002:a05:690c:6607:b0:8b7:5d38:1f18 with SMTP id
 00721157ae682-8b8e33db3admr12999007b3.61.1797751632446; Sat, 19 Dec 2026
 23:27:12 -0800 (PST)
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
In-Reply-To: <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:27:00 +0800
X-Gm-Features: Aa3M54rm0sbr308trkE8UC6B3jklkSoOiSQ22TEzhFD1qujVmt1fggCr1flaLts
Message-ID: <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Setting ratelimit flags after every rejected request clears the interna=
l
> > initialization flag and replenishes the budget on the next call. Set th=
e
> > message flag in the initializer to preserve the active rate window.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>
> Queued up in efi/next, thanks.
>
> > ---
> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> > --- a/fs/efivarfs/super.c
> > +++ b/fs/efivarfs/super.c
> > @@ -96,12 +96,13 @@
> >       storage_space =3D remaining_space =3D 0;
> >       if (!sfi->mount_opts.nostatfs &&
> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INF=
O)) {
> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> > +             static struct ratelimit_state _rs =3D
> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> > +                                                RATELIMIT_MSG_ON_RELEA=
SE);
> >               static u64 storage, remaining;
> >               static DEFINE_SPINLOCK(lock);
> >
> >               if (!__ratelimit(&_rs)) {
> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEAS=
E);
> >
> >                       spin_lock(&lock);
> >                       storage_space =3D storage;
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
