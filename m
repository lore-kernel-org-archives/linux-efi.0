Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662180;
	b=k5DWvNDIDvXhtn+7D5WscgTujq+aEXwS4lsmeGG9ePm/G3avy5yTkwgS3sNn37AZwfwF
	 GYcqZD2kU8wT/oxOvG82S5/HUBJ74PzrkjO3mbG9nUVNJYknpuIqcK/q5q/uzIj62zHiD
	 D2yCh2kCih2xtjAeJxnh+naMyADvP/ognHcWe5kk2LuCC91b3P6V7yNAuq+0keju8OpyE
	 /AKJbhLTnnDOXtPC0iYO2VyQ6GQlCIfic3i7vy83hGYGrXLMU+UYqFZtwGzKTJPBZzcdW
	 qm7Ys3kIpi5//a76QSa7TX85ZHcAyskkL9NbBC0jkrbVAvOWKiwmMBdJTp6DJEuXNCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662180;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=biojHIDA7bUHPl5aakLKm7GLkxCTPwEKQ9EH/XtQv0Y=;
	b=2Udt8jZcg+nbN0PGeLw1b/D5FwaVwVSflMfvmjgA/T+ib7qQ/XQAgD51oIpVwvtZuIsI
	 JMCKJWDlHIfLKtS/RWLLwvDnvSH7SggYYkQHC45aIjtfRP+KUslUj3dsfLImmmW2vKIZj
	 gUyf9dRtChk+w8FV+WZ8zGo69eJ8z4Kh/olNAgmdkzenEJHhlKH3RGIwwNAoE+T8hLspq
	 9Zwo367ESMmbVHIv34lzVxQacz8mWr/mmBsUHk7g1OoZpnSCEv5UH+UHm4w6eymHoJ2Oa
	 WCm+X616fSfUvPdGGa2MUYNzCb6dM1i2haBlOr1NhFmJ2wLmF7FXNaqQgzzn251cjnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=javOj+w+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.0
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B837E606A31F
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 16:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B837E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=javOj+w+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vDiS98kuVc2YlhHPJir/C2AbbkyYPcKoSjI5hl9wcN5KMqcMB3rR7tWap7Z5mjezGM0TvBRSURBUErycG84TMCcEYxJ+euANDF0Q3PL/Ez9ToEJwgvyKnSIoVn57CO9EeI69/Fl6Xm95WEkKc4DleqSgyfKCOGa7O1Ah0PLajforqDpw1EdRUIGCvPr0zQVGU1JtAZXjcyoG5OTI14QVshEe7Ur1zUfCaCxzCGG09pfku3jVI15WvZcMPQBO8hDKlEn5vaPqwADmTNL5868bZcwE8S781guEjANABR4YWyNlwIKADIOaDF+6WgBGgzSbz1nSmONeWavsJNpxMOs1vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=biojHIDA7bUHPl5aakLKm7GLkxCTPwEKQ9EH/XtQv0Y=;
 b=vB5501sZ01cIErPv/NtSjnkq5taxow9SaxoXdcIEIM8aiNb/V/eUODPMGtFtFPam/9mYTo1oFcoT+Qb1GhW2PeEFpWdpx2K1pMn5FgdVFsZVGOWJxpwxGIf+bFy3SRwwLCGsKoaDlzsd4iMDN6D9XZGjDhF/ERD/LXM3UJzXJPG7mYkRQzCSB2IuDTANceXdWr2aIiTE3iUXb8H9TRJkusfn75aypaZZSamzN8CS5X9wvRODixyT8vQG1wBXh+jo8UfWbnrrgCTcyfdGjE3IXBwhlG+oD6msJnWdNy+1sOK2EjsxxQChB3MagU/FCotwtUQ8CjYSpq6rgIos/oeDXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=biojHIDA7bUHPl5aakLKm7GLkxCTPwEKQ9EH/XtQv0Y=;
 b=javOj+w+XIO03aIB47oB6SIufrs7izVMfMNPYhDXd5Ko4zXAp0FI0Mw3y4RRn9Wc3zecR2ZgIqdWNQm95HkNuJQwZW2jRW0Dhj4WizEUnK3nN1l+SF/K8AoVDwB/2Pd2/wqUYGqrehLFgk0jWNH3rLJgsJdTlK3vbCqcnpernKw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by BL1PR12MB5946.namprd12.prod.outlook.com (2603:10b6:208:399::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:48:17 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:48:17 +0000
Message-ID: <c16345de-3000-467a-8dfa-59bfc3877d1e@amd.com>
Date: Mon, 7 Dec 2026 10:48:14 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] x86/efistub: Obtain SEV CC blob address from the
 stub
To: Ard Biesheuvel <ardb+git@google.com>, linux-efi@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Ashish Kalra <Ashish.Kalra@amd.com>
References: <20261204154842.414894-5-ardb+git@google.com>
 <20261204154842.414894-6-ardb+git@google.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261204154842.414894-6-ardb+git@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0P221CA0048.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::29) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|BL1PR12MB5946:EE_
X-MS-Office365-Filtering-Correlation-Id: 8af48e60-c28e-41ed-e866-08df5481e441
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261102123227099003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	R0uYk4qFZpJCh001pJbysTplkZhEfV5yHGnjb0dheGqLACXGZ5kdM4U4z457JqtJmdkT8Qlzg3DUnqOuvPwdHgL1eO2iF+s3lnhG2Zi6I+RGnGTv7JJWeFJJlE1wguKfTrVP/olWwa9Ei/uC3779cONIflY1WoAogSrvW4ufcUWpUVcqY+RO1bkxgu8Jn/5MjypAl7LA+IIzPRunIPjAU5XkpSdFqv0tjjHv6+XPylvJoHtoTc03r3FtwJ06N+Qk2+DKjH6VDzML6MzTWb5VpTCyZufAp4/N2Jl8A2SpH4cjUPMXwh+7tznSbM/TKW28YOxgIMDmparkBWtPEmjiEY5tXp/XsoNUS898xj8mKsa/Xm2A6h4rR4SwiMHyJ8+eaPwNTOWBcIWdAOnSSFnCuu2K04Pgs/qG7siqjVZdqpfYesPwF+Qq9UllzoxXoxKX3LnVvwhMA5id7L/os/VJrE9kBTyqmzdp2R7Vb2JCINbh1lXSCri6nAKJXIXpNAKmSJG3OTK6k/ALUIQm6/+eGIAvYZgZZIixePFDF4fHDGdjlPSJdMyJx0lR1z8wVvlOBXudEM98HzhbqcrtF1MpoZQ9hAYxQSaD+ghTtNTJYUv8T3PJ2Yuty/lxnwoYy/+1SkydIxAAeJPKWax4okzPrTBo1XzA637NHIEuFf3+fJ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2llb21KYXVCR0xYTEQycDk4Rnp5KzZSTSt3a21JeXJvdWNBRlY5OEZ0OERl?=
 =?utf-8?B?Mkx6Rm84UVd1c011RmRmY3JzcWlpV1pTRGF0NUYySGJic1JCTWZWL29QUU93?=
 =?utf-8?B?aUc3Y00zbHhxRlp4K2pHU1RlYUxaTFZEU3QzOGhPM3czZWJBL3hFenJ2cDJJ?=
 =?utf-8?B?Mmw5WnNKOUtKVnhQa0kxODgzYkROcUdqM21zOEpabkJ3YlZyc2cvZU14b2N3?=
 =?utf-8?B?K0RUS0hPOXZteVJFaUtEMzZ4Nkc4V0pkTVd0aEVxcCtWei9odDBEZ01abmQ3?=
 =?utf-8?B?ZW5WclkreU92b0lLUnFtVFVDZERRekIrODBQVFVFbEh6MzdsSjRIVWg0ekor?=
 =?utf-8?B?WW82cWNqbXROT1JIQjhxK25NOVllRWpKUzlyZWRzd1I4b1RQd0dmVnVEMkhu?=
 =?utf-8?B?blJOUnlOUmpoMk1lNytPekVqamRRWVNPTEhkNm5yMThKVWpmN3FVQlRTamQv?=
 =?utf-8?B?ekFQeEFhMkNOYUhpTUlEcDhhOGo0VlFSeVdNL0s0bzkxc2lPMGN4SThyS01n?=
 =?utf-8?B?ZTFmdUhjYXpmL1hzbG1najdBUHIyNHRLeFhLeTlVV2RDWWNQTXo2Zkc2UkVv?=
 =?utf-8?B?aElnRnl6UGZqQ2E1OU0wWmRLZkRyWTlxSldiSHhvczNESTIxcHExaVQzVjlw?=
 =?utf-8?B?VjhYQ0ozSzhWd1phUGUrSGIrYXJ2MHhyMlVXd1JCclJlOGFjMkxhUnc4d09K?=
 =?utf-8?B?VkVEVnVtUGNxTUdDdGhGV1NUaWZlSHVHVVFHUVRORDRDYjUyMzdYL0lrbTlo?=
 =?utf-8?B?UHFPYy9UMlloRGpwTURTeVRxTEtyTTdMN2hTVGQ5eUlnMUZnWEFGaVdsN0dt?=
 =?utf-8?B?dS83eVpDRGp1dzUxcHE3V05tcnM0dWw2NmxPdjRlTWlEbE1ENC90WGRpVFVj?=
 =?utf-8?B?ekdvemNLcEcyWU82NUxKc0JjWWNySXoxQzRyRERHTjgvSFpiUGpGSHYwT085?=
 =?utf-8?B?NHRlTXdhK2x5QUo5d0cxN3Q0azM5bXdlSU5RbkYzVmQ2MUxYRmxOcUZ3enMw?=
 =?utf-8?B?UVRDQWgxM01iQmU2QVhQejJ0WjE3dWU1OVpQckd5V0kzTlZtVlB3NGpPVDFV?=
 =?utf-8?B?T2xpbVU3RmtwOUJxcXNXZ214L0U3U0tmakRrKy9oY0pIK2t4V1Q5dmxCMDNK?=
 =?utf-8?B?eHFYUjNMdk52bjB5czZJTTgwV2RyNy8vWHhiTWJ0aTdrS1cveWlnemFkR2Rq?=
 =?utf-8?B?UVVRVTZBdXRKVnUwdmpXd1YwM1lEWDlra0ZyazRnbWZFTG1KK3l5SnNFeWpS?=
 =?utf-8?B?WUhCcWx4NHpSa2dwckcrME5Ib1dBdlZrRmN4UnhsNnEwYUtlQWtoRGJRcGdX?=
 =?utf-8?B?Uk1EV0xIQUorMkNlMkRPR2Fyd0lnUFBmb1hMOHFlaHdSZnNUK2o0MFE1R0xI?=
 =?utf-8?B?TFFnVnpnL2dLYVhtN21uOGQyRDRheWtxMGVCNmpLczFMT3QwdG9BSFhJWFJO?=
 =?utf-8?B?alc1S0JRQ2lIR1N1WUhubDhOdndlNXlUc1BJTHpIZjRTQjVPQjI5NU9nV2tn?=
 =?utf-8?B?aFdwWFFrVGZhTTlRTmJWT2pxRXR2aHdqQkxCbmNNb0lCVFlaalVCNW0raHY1?=
 =?utf-8?B?K1VBSVQ0YktsTW4rU1JaS2IzRERaMFNOYWxzK2JqWHV2ZzJxMUxxajdCbEwr?=
 =?utf-8?B?WW9EU0szME5mTXhaRVJXTXZIdUt6UDMzRkl0QW55dWNhSGFQTGNyTGVtaXkw?=
 =?utf-8?B?dGJXNTc2VHNZSGZmWmRyVHlqY0I1eFdPaFlPendvU3I4TTRxNUZBNTdWeWd4?=
 =?utf-8?B?MExwNHVXbjNvWUxacTV5VnYxNXJqRG9hOGN4cTFtUG1VWGNncWlWQTk2cHUz?=
 =?utf-8?B?VnRPT096SVBWbXU2b1F2VDZta0ZUVFg1MUIvYlZReiticFVmSjlrN1ZaTWRi?=
 =?utf-8?B?ME9yWCtWRm5YRHAvS2JXRDJMUTdJOEd0RHJUTml1N3A4Y0pBZTVwS3J0S0N4?=
 =?utf-8?B?WDNDbWpVZk1UenNTS3JzUCs1TkVSOU5xbWtFbmNXUlUwcU1hWlU3Z05ZRkFT?=
 =?utf-8?B?UktMQ0p1ZzdVWXhPZGczc1lCc0hzbVhsNndoSWdORzJSdVE5M2xOVTlZVGVm?=
 =?utf-8?B?VXpITDBrQ2VjUkliUEVNYkxLQk1vdFY1OStlNFJUVGxNNENUakM0dlZqQ01x?=
 =?utf-8?B?UVB3R0FNcnB3RTREa3ZnbWR5UDN6SUQ2cmNpQS9VMjNyV2lnNTEzV1JDWlRZ?=
 =?utf-8?B?U0hsZTREbzdqc0p0TE5WS0FlK1daTWs3bjVzMkNXNENTbmFNYU4wNmtpZzJy?=
 =?utf-8?B?c1ZaSjhkRERXRHIzV0ZyWXNYSThPVDFGalhqU3o0cHRkV3FEaDl1ZC9XRGN0?=
 =?utf-8?Q?re0enkJee/44abypGj?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8af48e60-c28e-41ed-e866-08df5481e441
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:48:16.8314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x+bdYlETU0fuonkNNHrQGD3F4ojcKp9K/QcjUOTzhbiot7qHYcuIHP8YV7vwdfSspPcqrx9sHuwSai9S1seSjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5946

On 12/4/26 09:48, Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
> 
> The x86 EFI stub no longer boots the core kernel via the traditional
> decompressor but jumps straight to it, avoiding all the page fault
> handling and other complexity that is entirely unnecessary when booting
> via EFI, which guarantees that all system memory is mapped 1:1.
> 
> The SEV startup code in the core kernel expects the address of the CC
> blob configuration table in boot_params, so store it there when booting
> from EFI with SEV-SNP enabled. This removes the need to call
> sev_enable() from the EFI stub.
> 
> Clear the field unconditionally first, so that uninitialized values
> passed by buggy boot loaders are not propagated, as the decompressor
> does in sev_enable(). (See commit 4b1c74240757 ("x86/boot: Don't
> propagate uninitialized boot_params->cc_blob_address"))
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  drivers/firmware/efi/libstub/x86-stub.c | 28 ++++++++++++++++----
>  1 file changed, 23 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
> index 253dd3ba8fab..1cceab57a738 100644
> --- a/drivers/firmware/efi/libstub/x86-stub.c
> +++ b/drivers/firmware/efi/libstub/x86-stub.c
> @@ -786,17 +786,35 @@ static efi_status_t exit_boot(struct boot_params *boot_params, void *handle)
>  	return EFI_SUCCESS;
>  }
>  
> -static bool have_unsupported_snp_features(void)
> +static bool check_snp_features(struct boot_params *bp)
>  {
> +	u64 status = sev_get_status();
>  	u64 unsupported;
>  
> -	unsupported = snp_get_unsupported_features(sev_get_status());
> +	/*
> +	 * bp->cc_blob_address should only be set by the EFI stub or the
> +	 * decompressor. Initialize it to 0 to ensure that uninitialized values
> +	 * from buggy bootloaders aren't propagated.
> +	 */
> +	bp->cc_blob_address = 0;
> +

Since this will now be a general SNP function, why not return early (post
cc_blob_address setting to 0) if SNP isn't enabled, e.g.:

	if (!(status & MSR_AMD64_SEV_SNP_ENABLED))
		return true;

Then you can eliminate the new if below.

Not necessary, but might read a bit clearer that way.

Thanks,
Tom

> +	unsupported = snp_get_unsupported_features(status);
>  	if (unsupported) {
>  		efi_err("Unsupported SEV-SNP features detected: 0x%llx\n",
>  			unsupported);
> -		return true;
> +		return false;
>  	}
> -	return false;
> +
> +	if (status & MSR_AMD64_SEV_SNP_ENABLED) {
> +		void *tbl = get_efi_config_table(EFI_CC_BLOB_GUID);
> +
> +		if (!tbl) {
> +			efi_err("SEV-SNP is enabled but CC blob not found\n");
> +			return false;
> +		}
> +		bp->cc_blob_address = (u32)(unsigned long)tbl;
> +	}
> +	return true;
>  }
>  
>  static void efi_get_seed(void *seed, int size)
> @@ -937,7 +955,7 @@ void __noreturn efi_stub_entry(efi_handle_t handle,
>  
>  	hdr = &boot_params->hdr;
>  
> -	if (have_unsupported_snp_features())
> +	if (!check_snp_features(boot_params))
>  		efi_exit(handle, EFI_UNSUPPORTED);
>  
>  	if (IS_ENABLED(CONFIG_EFI_DXE_MEM_ATTRIBUTES)) {

