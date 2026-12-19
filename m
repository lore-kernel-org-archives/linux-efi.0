Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687932;
	b=YWKoryLiHP/MsVEJiNN0Q5GNXPRIXFtwj8XzPyNPzI9/WYo9FX4e2SuF3sBDsaDINmUt
	 nYml9fjz1pXiEcRd5g2L3kjJS5tpjO28leUL3nP747D8O6OHQcD+2LHUQ+OJs92JZv55Q
	 ejqHBHi4g5tMJ2/eUpAXxOMyQdDXGSroDP0llzP5E/FUOEGOV3IoDWtEqNt1G2Gwhm5oj
	 T6DeqNRVzq5JjiRBLaKMxo8O33raO+5hhIb9+uzLxnxy/dU9m3V5WH+5o6Bx1zcXGiyB5
	 AsLxpshEkXz5vkXCyF0Qg9tz5HgNxTZ3Nfl2uR83b9N852VMS1y74jhS7RKYg0C6K+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687932;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pOlgWv3lQm+4beQGcTPYG9qUg/oU4/Z6XhukvXyWsgE=;
	b=AZO6FcqEqjxgd8Hp9vWQMfV/9rfu/6BWIFrD/tgxu5CtnfBoenN6KV8alJS/KNo0Uf1+
	 GJ4LpdVwVJbivrg8dwg4CIc9Q9bpZjvgvrvXFkPGjdmM9cHb8v2YEsfn8Hr+d2+1mJfrQ
	 7S3BS7mJPxBJpayIaGZbyEnwxEdHyT5AOoZgE8gnZ7n4+Eu+aNHg0YLwyygixPJZEBp43
	 PkYqeOfjcAJyWXuYmKLNFmIYIfqVpTHpddynYx5Pj1f3gtcIW0dl5hq1WgCyWzhJA/WkO
	 U/3Gl7Tn+/IhqCawnuOakuN07qkcnZc7AH2AIatixck78I9GSBGSYiuCZe7N1KYXQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY17JpET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CEE606A337
	for <linux-efi@vger.kernel.org>; Sat, 19 Dec 2026 13:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY17JpET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B09A1F000DA;
	Sat, 19 Dec 2026 13:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687931;
	bh=pOlgWv3lQm+4beQGcTPYG9qUg/oU4/Z6XhukvXyWsgE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jY17JpETKX3oDT+3JtH3nreWpm8WEct5L5sGGtoLJEBLmYB0serXPPt9rcieDopm+
	 rm4+zodtZTJlLfmkd3Y1Sek8VPbP+0xHamf3RFP8iPhO9oSSnMqzJs9oWbDHip5W+/
	 5KFQYFPHEtc+zjJdAMRnLu0DPxPVdn/5qw+8AG0M3UmqVHEWaBfUTMOVHQo4xKWY/1
	 aUadFSCeMz9eyuaqbL8ktNdxXKte6qgTaJjV5e1pwO6MAuQYaJtsRSjVrgyt5kIT1J
	 PcJTrZjtx5QpOHGVcU39JuX1QdCmQeWQD7zUGl7djB0faSboLOwSwUI0G6KSqCHKlL
	 1VVi5+F2DAufA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6800E198003A;
	Sat, 19 Dec 2026 08:45:29 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sat, 19 Dec 2026 08:45:29 -0500
X-ME-Sender: <xms:d4oma8fWzKRKx9WROhYnqRL-hDA1dIDlHZsQDTzKbKSa8C6CqsyimQ>
    <xme:d4oma5AQMaGRHDuXWEnbZ-iInmP5uv6kCnjxiu_RtqApUlJYv3a5SCy2BcPFpsQPV
    c8U2mFKhlJZoljadOfTerhqtYwrBOYpzMoAk5UX6Sjd1Fek-n9U5sEH>
X-ME-Proxy-Cause: dmFkZTE5z4juxs2abyu/9LvxsVncXKWmrC+DTD2c1Ee00zW+kQERprM0tKL/rHDovpqxzc
    p31i5q8/tOp8eBC+Pacg25NRqqkTV92n2tYQ/7hC32H4jzhV4oDuav+y/2mStpCg2S+DMA
    KX2Xxhk0TmZdaeSpmCTlYzwzbCb8Z+FghZF0ZjQr/EOnTFeyy0NZ72P4JolaLtjzXaDtuE
    ght6Ug2ajU/8ZkBaOs72cVJSnsNiTMIHmvN92BRv0OO6yyQKYsuXGxXB188AoL9AZkPUF5
    sG8jtJHbpKRWmonzbb792FoefZW0LNAdKDI7vSLWwtW4L5neqFNia6NEULAkwTiTDcQ6kw
    4NEYUYsaVKka7OisR2pP6H41EE4csJbRQpamx+rSeaHjkft9XcYZbMwUDPuvTb9aZ/G2q5
    VfBSlZPzmB9HeLeotBEeBra3koZQpX0piY9U4/g7EeLni1xix+N/4XOA9jfdOY5fSNtegy
    iWBarBsUdNLd2kAJ4cMT0XjcJzC/mVqTuadwIKzgEdlwwegam+++kj/XT1NtsU0iuiuAzv
    liH3nzUdml6YqB9IAWXf312PjKkCBjJcRrJfD7qldKMwqoW7Sqs6ndVCCLBW2OtjrNw+Wz
    8tWyskalmSXB/JxW1XceqYMzoMvrPhS2kvghiCw8Ll4GpGTKkpHA7e4ZDPSg
X-ME-Proxy: <xmx:eYoma5zRh2WmRBef8xssXdF_tMpBhhuv67vVcNTFin2oKyXOVTGZlw>
    <xmx:eYomazSF3zkPFSUHQrMVgXTs49Skf4Byqwns5OIdiZDSQ3P86lJbhQ>
    <xmx:eYoma5_9BoJy90Y_znIw-oLTBfealMPw_UiDxq3l3oDz1aCBzkMwUw>
    <xmx:eYoma5vUIjbKBnfwCYhliYEOYU5k0P70lsFF-REM2NaQtXaKfeMdNw>
    <xmx:eYoma5MYf0OMHTPwwiUlxa8Oo8blyrkibg79CSfNODQoe44Nn8DUA6EZ>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 63077F80093; Sat, 19 Dec 2026 08:45:27 -0500 (EST)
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
Date: Sat, 19 Dec 2026 14:45:06 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: l1za0.sec@gmail.com, "Jeremy Kerr" <jk@ozlabs.org>
Cc: "Anisse Astier" <anisse@astier.eu>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Yihe Zhang" <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Message-Id: <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
In-Reply-To: <20261219082233.735061-1-l1za0.sec@gmail.com>
References: <20261219082233.735061-1-l1za0.sec@gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> Setting ratelimit flags after every rejected request clears the internal
> initialization flag and replenishes the budget on the next call. Set the
> message flag in the initializer to preserve the active rate window.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

Queued up in efi/next, thanks.

> ---
> diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> --- a/fs/efivarfs/super.c
> +++ b/fs/efivarfs/super.c
> @@ -96,12 +96,13 @@
>  	storage_space = remaining_space = 0;
>  	if (!sfi->mount_opts.nostatfs &&
>  	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
> -		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> +		static struct ratelimit_state _rs =
> +			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> +						   RATELIMIT_MSG_ON_RELEASE);
>  		static u64 storage, remaining;
>  		static DEFINE_SPINLOCK(lock);
> 
>  		if (!__ratelimit(&_rs)) {
> -			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
> 
>  			spin_lock(&lock);
>  			storage_space = storage;
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> -- 
> 2.43.0
