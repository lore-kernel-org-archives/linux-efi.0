Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662775;
	b=lvSolCEC15F2D0VPRVkL17Bb7b9rDMF7LPfZJdGbnpIfJHqjypKbtTHE7bZILsWrNRRD
	 57hg0cAirli9Rv2sZbP665ta/SlJ31U76okAGq9Ler6eGuY5p1JB5KgegK1YtX4LjfUwp
	 qOuT0SWW7lO8SDHd2gw1SaTFOgCusybkmJ+/v9B2dFfesKYFT1E2x0Yrw3HtbCV6kBrOe
	 vvGu67kcjzXRty8FCdhbKTYdcgRG3iSkuzxhu1HHBGcbSgLpa/snGNQ1uetOf8F2C+Lmt
	 pfC93Q9w8A4PsudVDlDXd+MGWgS/wEsh2hPQJnBeVc0LwjYvgCyuXIaUO6m+VMywZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662775;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=FEpmxxzgORvCVYeNuIz9OPs26gBrUujY3UQvvV9NynY=;
	b=n5E/7NO1uesFOiOM5EgnwC2x6FTQ4nkQZgj+dd0PbIUQMYzYXynefiEDb9OpGS7LPhRQ
	 7p9jphkY8iZJ+Ys1e9TE/ZuthtfFJMDSlprViJvTZmOF9ofcuklqNP6HPAnx9+Ip69lj0
	 yRM/t0a3lwL5/K1uRivkNe58EIWE98ctdyF8JlM8CqexYunHvTiJTOWYZDdyyejAE+3bl
	 LH7nESLoOK1TuVu3fca7pOHCt5SjSOzLGrDLBvdwRNNMyyQCCBd5KCvB8bVHqL/y5Z7oK
	 iWwnMnSaX6fyg+fYO1HZbswkNHW80tPautg/a2Tey3s+YnPO4rge3Cttcg32l8xnCCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvU4ok73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64018606A68E
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 16:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvU4ok73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F431F00A14;
	Mon,  7 Dec 2026 16:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662775;
	bh=FEpmxxzgORvCVYeNuIz9OPs26gBrUujY3UQvvV9NynY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RvU4ok73DJjVGhiUseGtrVYdpoaGN5PJRU7ASCO6rR0Xe38jvpak+7USuB0dBLQXY
	 Rej/PlN9zzmKeMikyNC/ksB9Dp8w/KJP8PSZZ20eUWc0bAs0Sv2gBP6AJMcGJnx7h2
	 MuGcdeT/KpG4j7Hy6ad8WDZTyT3sq94ktV+G8SNAVVGI2SmKNG6GHvnoZYhONyUXlq
	 92FR+i2Y3U1jF/yItUcjRCbSdkWCwIS8h8tHYifD/xWe2uOCvEdil7+SkKGinuGuxE
	 GBozr9GQ29P7ZjfJpt+E+1sF7klVYzqQBMU5x/eHHY/2Pj4WSmF3GneQMVrH6f7Rzt
	 396Njr0Tr1wEg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id CC5B4198003A;
	Mon,  7 Dec 2026 11:59:32 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 11:59:32 -0500
X-ME-Sender: <xms:8-UWa7oXfuxbvvBtTMDv8b86sVQ626uMJIdDs_ZYcTBR1D1L8L19xA>
    <xme:8-UWawcKCAIK-6d9BBGsBxHOMZbKbdSBEZ_husUtlaTKdFlFQxyjczuqoMSCBK-2G
    jvPIdmzsqGzmjSoEX0xKItarTpafrizI0onvih_P_yO0b7HHJm2rkKD>
X-ME-Proxy-Cause: dmFkZTF2F50wPbV2vxQiuu2EhLxEeE6TDgoQIki0d0QtxFby40SPbT7eGl3wuajhd095cd
    GDyRZBuM8yS0khtKnIxTK6ypwYoSbwP6huyilepF+rfrY8icG+uuNppuhkwYqVjnxe/gCJ
    czbld2+TqDpIokcxmGmKAaKfm4OU6u9LuMZJZ1v36cB0/BmCfAcamPmsP/SDy9eWJMvKYi
    MCByLCGfLLS7/lxzu4k6HmdBKyPtzWh8aalhzEbxecxbqgMNrAuY14PoszUjO1aGst2mTG
    p70havyhr5EVDzuD1Yx0mKh78st1J7WebDzXMdACozFPKFriT2wSsxIFu++uRwh7Urhpmj
    KIhVfqzKJvPriSfXtLaSuNMHrZfSFjGHDzJWWTFgDT0uR4kRVKYyTGgGBeYYCa6ocbXdlQ
    VCSKJ90mai7Ld6oOV/5uw08pStK/w5cjrY37HAPkJH8vm9+ioJCDZqGPxXfG7nijkB5UXx
    rSFdhKMd9hg4jJjjU2WVqbsTKPTgKuvIlMw0LJMuJsykE/p6Z9URpKOpjfMrWfBLsvqNBk
    kOcl88vzcJtDnhZGAAYGUjCS+J+r0MPmCptgrFQiuynXQS7nbXEQvvoAwkOAp2szMa7Vel
    rlw0/4yReUSBNLJh6fcl/i3RglsZENo+pQ/+XFyS2K9SuDGH6xTRqlg/7nmg
X-ME-Proxy: <xmx:9OUWa5vouBo5H0K81_0TB97gg56YBNQW6BWNFh_d2RjO5C-jADYHRA>
    <xmx:9OUWaz92O-Dlz6J15uqcnkk3B2__U9sScJYWU0xP5WuziLQ6Sl48rA>
    <xmx:9OUWa82vt75fDUTtpsotNzjlTAYVyKvRogI8u7-8cp1M2MW1xWStTw>
    <xmx:9OUWawBiIBcxTbu4BhAmyUtjgMtrGXeELIieRXcpQ1LxZ_znhPKOFA>
    <xmx:9OUWawcCD5_lXSVNkJoY5S5ECwiphVmWwG4BxFM96teowLuL4a8qTLTy>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 605F9F80093; Mon,  7 Dec 2026 11:59:31 -0500 (EST)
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
Date: Mon, 07 Dec 2026 17:59:11 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Ard Biesheuvel" <ardb+git@google.com>, linux-efi@vger.kernel.org
Cc: "Borislav Petkov" <bp@alien8.de>, "Ashish Kalra" <Ashish.Kalra@amd.com>
Message-Id: <6cf604c3-313b-4c1b-8b77-5458be4ed778@app.fastmail.com>
In-Reply-To: <c16345de-3000-467a-8dfa-59bfc3877d1e@amd.com>
References: <20261204154842.414894-5-ardb+git@google.com>
 <20261204154842.414894-6-ardb+git@google.com>
 <c16345de-3000-467a-8dfa-59bfc3877d1e@amd.com>
Subject: Re: [PATCH v2 1/3] x86/efistub: Obtain SEV CC blob address from the stub
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, 7 Dec 2026, at 17:48, Tom Lendacky wrote:
> On 12/4/26 09:48, Ard Biesheuvel wrote:
>> From: Ard Biesheuvel <ardb@kernel.org>
>> 
>> The x86 EFI stub no longer boots the core kernel via the traditional
>> decompressor but jumps straight to it, avoiding all the page fault
>> handling and other complexity that is entirely unnecessary when booting
>> via EFI, which guarantees that all system memory is mapped 1:1.
>> 
>> The SEV startup code in the core kernel expects the address of the CC
>> blob configuration table in boot_params, so store it there when booting
>> from EFI with SEV-SNP enabled. This removes the need to call
>> sev_enable() from the EFI stub.
>> 
>> Clear the field unconditionally first, so that uninitialized values
>> passed by buggy boot loaders are not propagated, as the decompressor
>> does in sev_enable(). (See commit 4b1c74240757 ("x86/boot: Don't
>> propagate uninitialized boot_params->cc_blob_address"))
>> 
>> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>> ---
>>  drivers/firmware/efi/libstub/x86-stub.c | 28 ++++++++++++++++----
>>  1 file changed, 23 insertions(+), 5 deletions(-)
>> 
>> diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
>> index 253dd3ba8fab..1cceab57a738 100644
>> --- a/drivers/firmware/efi/libstub/x86-stub.c
>> +++ b/drivers/firmware/efi/libstub/x86-stub.c
>> @@ -786,17 +786,35 @@ static efi_status_t exit_boot(struct boot_params *boot_params, void *handle)
>>  	return EFI_SUCCESS;
>>  }
>>  
>> -static bool have_unsupported_snp_features(void)
>> +static bool check_snp_features(struct boot_params *bp)
>>  {
>> +	u64 status = sev_get_status();
>>  	u64 unsupported;
>>  
>> -	unsupported = snp_get_unsupported_features(sev_get_status());
>> +	/*
>> +	 * bp->cc_blob_address should only be set by the EFI stub or the
>> +	 * decompressor. Initialize it to 0 to ensure that uninitialized values
>> +	 * from buggy bootloaders aren't propagated.
>> +	 */
>> +	bp->cc_blob_address = 0;
>> +
>
> Since this will now be a general SNP function, why not return early (post
> cc_blob_address setting to 0) if SNP isn't enabled, e.g.:
>
> 	if (!(status & MSR_AMD64_SEV_SNP_ENABLED))
> 		return true;
>
> Then you can eliminate the new if below.
>
> Not necessary, but might read a bit clearer that way.
>

Yeah makes sense. And the "bp->cc_blob_address = 0;" can move to
efi_handover_entry(), as it is unneeded for normal EFI PE entry,
which allocates and wipes boot_params itself.



