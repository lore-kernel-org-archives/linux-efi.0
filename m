Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754934;
	b=IKR/SbiEyVk92VZKM0L+SkjYM1+BZfIzkjAl57Usa51jbgae+fU0Adik5ud0xSkDq2eo
	 h63ag75/4IOSbwQ5cHfDG5bAPa2AoDtyt/e9d82I9madw4AVti7t0qwcYzco6EgbQxiMW
	 qlJ+K04UDs5hLJtk/TLJ7OnUw1MOoMnzkyyPLqIwd8PaSy3YKW36Oo1Vm/RPrvOVEyYGr
	 IxnmGlr7tPfi4UyKE0mWAcZMtY6XGkJettoQyX9KRrRGn2Jl1Op8txwzSsMUI4t6q9pNJ
	 zEqe2v436CRP0uoy+wlXaEGqLYytA8SjPKtggqKDJUBSegN+h9hm2l3uje9z4Gbem4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754934;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=i/8qxwsYt6fIPfXTZ2yMIsLIVK9t0v0RuBj4DarJNn8=;
	b=uoC0V7SVNYSUB/v7rt/aCAmed7w6ru+QYANuDB2UIaNIiRMKgDNHCKeHil0nGEZcAoBU
	 n47oMjqSptzDpLIzglLwdFNKQKuLr2NbuyozQETP5dJstJXJTZCft/6nOk+SlSd2yrIoh
	 9VwyTWk73eWTZ/EYxnXnIG6eRqrXeU32F2ej3+ZG4gwM45O38/9sjrivxQXJhD/+Pd+6R
	 5qyR4tx4bGHJ+/6E1UMndXwgyiRwS4JzqEQti5qEqRqVwNZ/IK8o0e4U+tnhTtt0jHC1n
	 stR8hWy6BgwtMBCwY5kRxaqP4xGyf6JYMMk2qbP4uwM+0TesfiKTBY9l0hzQQQcvNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1MGdEFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1399F606A32F
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 08:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1MGdEFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5751F000DA
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 08:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754933;
	bh=i/8qxwsYt6fIPfXTZ2yMIsLIVK9t0v0RuBj4DarJNn8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=U1MGdEFQt4ngNBbPuFSo81U7hl6DmtzCrGYLrH/Gcb8HLLZYNu1BDLXLB5N7Cqhtu
	 Ly8ylHVOYsPQwcs/nVycdRZh3PpN0mVhM9bPatQZJi6Nw84GG9aDQAf/MDw4/dqGRJ
	 tv9+OCY57Ut7l9kKtc5Vn2qTXomemzTWfXqlWM90rq0IKuOLBYWnT7gonSlgnvj/SP
	 2v0fj7xRYbpsXxneosLepb4/xxuV1BNa1EPKZioJODCAUyr3xOhWP/puIU36OvVGJT
	 6VMdLTrO9/jUSnUe7FIeeiIR61UJTlF0Hm914XiIqqu4BioesyOvbjLF13wDWjPskO
	 ZcOScDeu/JlGw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id BF1AD198003A;
	Sun, 20 Dec 2026 03:22:11 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 03:22:11 -0500
X-ME-Sender: <xms:MpAna2t7DWXvyTmIp-XmlmIoPqjSOFPbaUIYnxRF9MUQtO_gzFbsNQ>
    <xme:MpAna2SC0o_49auzG6FX0nTlehxl8tI6zc8eSz89W1TAP9QgLt_8EuvQwnANAOXaC
    Mx1C_b2qFaIRlRJvTZO-iAOub0eSUSn7nC2hojQjo98r0VsQtNZn0yL>
X-ME-Proxy-Cause: dmFkZTEeO19gdqfxRA7EqmbZptLucIgNANlfEWSrtTzlVYOe/a6ieiHRl0gAM7gYA4ssX+
    27PK4YHEK8Pob2mtpwHTPFao0DV79CLC3d71K9i3Q4u5e2xj6PGKwZco6f/8TOW+HO8yMA
    6eu25WD77nKNNjEfoFD8TDh7j9pvrhlw7jzL/drwehzcKVuScW1T6SQLIw08OGbIrNSF2a
    xN+ELIh4d/byn/cxmERJI2HILNdW9pblY/QzYYBrREXI7bueGUe8JofM9hrqeYeYAMuPFr
    4MbI1YBb4mEoKJhlvS/xYVcYK3eJTlm8JqmEDkHb346JYvKCfBooHWbOiLnxcqFTv7zFB0
    SKENnxWvAi5UDIhopCffAujQX2J1KSJp12V8rQ3lecTqHJmwMSk95QWY3aCuUSqd+JXkpw
    86Wk+E3j34Ag9fDvAcGNg/J4F6C7UVC+KbbLyTvUF9Z//Kb1yFZiVzt0GiEATfzdVk58CU
    WRl14kH6iH2jGCUnCUyt3TJqeTzIRHBsHFeMiJ3aIEjIiPbKhHDMRiE4PQuVBTROHlS2t5
    H3ccTbeOGINSRwMg+MwN7mHdKz+0zO0a3CyWTqYcR3C55dPGb+LimGkF+feAjmLB0s5Eiv
    RPBvDBf30B4lMFhFwWBDkAnWQkljAyontwXU/ttjYoaii2q8RzN0HGpFi93A
X-ME-Proxy: <xmx:M5Ana4DfGwGhZEXDZLpsDk3LTLjVjMqcajzVpOo0k7N4f6p-NIX1Eg>
    <xmx:M5Ana0hHlAIAOj6F5PU3OykiJw1mcaViAegcnehRo-VDHhC1wkPLfQ>
    <xmx:M5AnayOYy5-empgmZ94C1HGAyycEVIclssXwUKmewKd24Qzqq-y3_A>
    <xmx:M5Ana882W29DnZ6MeIEfv6f3wm-ARNU_pbsAK7ORlXUZ_mYIZghi5w>
    <xmx:M5Ana7egq-iERKF7RZ1kJ5uo0pLqfhaICR7zV42eKyxcRYZggUcMbTVy>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1DC8DF80093; Sun, 20 Dec 2026 03:22:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9X7cuwqiRqk
Date: Sun, 20 Dec 2026 09:21:49 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Li Zao" <l1za0.sec@gmail.com>
Cc: "Jeremy Kerr" <jk@ozlabs.org>, "Anisse Astier" <anisse@astier.eu>,
 linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Yihe Zhang" <l1zao@zju.edu.cn>, stable@vger.kernel.org
Message-Id: <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
In-Reply-To: 
 <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com>
References: <20261219082233.735061-1-l1za0.sec@gmail.com>
 <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
 <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Sun, 20 Dec 2026, at 08:27, Li Zao wrote:
> On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.or=
g> wrote:
>>
>>
>>
>> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
>> > From: Haocheng Yu <l1za0.sec@gmail.com>
>> >
>> > Setting ratelimit flags after every rejected request clears the int=
ernal
>> > initialization flag and replenishes the budget on the next call. Se=
t the
>> > message flag in the initializer to preserve the active rate window.
>> >
>> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
>> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
>> > Cc: stable@vger.kernel.org
>> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>>
>> Queued up in efi/next, thanks.
>>
>> > ---
>> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
>> > --- a/fs/efivarfs/super.c
>> > +++ b/fs/efivarfs/super.c
>> > @@ -96,12 +96,13 @@
>> >       storage_space =3D remaining_space =3D 0;
>> >       if (!sfi->mount_opts.nostatfs &&
>> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE=
_INFO)) {
>> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
>> > +             static struct ratelimit_state _rs =3D
>> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
>> > +                                                RATELIMIT_MSG_ON_R=
ELEASE);
>> >               static u64 storage, remaining;
>> >               static DEFINE_SPINLOCK(lock);
>> >
>> >               if (!__ratelimit(&_rs)) {
>> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RE=
LEASE);
>> >
>> >                       spin_lock(&lock);
>> >                       storage_space =3D storage;
>> >
>> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
>> > --
>> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly rep=
roduce
> and verify the issue before resending it.
>

How so? ratelimit_set_flags() does clear the RATELIMIT_INITIALIZED flag,=
 which
should not happen, right?
