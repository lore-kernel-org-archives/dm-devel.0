Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055280;
	b=vRMC0B7csXXwN/EV+BzFWgai1CfpzNYeaAchCh4PPGCSe7jzlMg6BHLJ02nQ72idB7uN
	 3cOyoNFaMiAZEX+jGXWKEZfZGt13dgcJzywzqin9om06huuZHeqOmXMIoCSUnTIpYboDZ
	 L15eAUTSW3JqtCtyIOfoCN8vsc8ZikjuPuFmQ0oSZNnJzgXE35/sXaCCPM8K3QByZYLR4
	 UZF79N8K3zpbI92PmjXhJgqJfeLnI5dDTQ0lzcLc7nZA6lK55hsZBAZ/H1Tt5Gr6OlBzp
	 2A26EOM6A7bLiF4tzVqQ/K+CPB4XrRgxwaocwa2DXuicF/gw8Mm7WW3u17zpf5BSBVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055280;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MtpA0ctc3fH7gWYT2ECFzrHF9szeCW4W3ysvgi1Q+i4=;
	b=5s8qNzOfL5K+HF5u1OroMLsNKIewJtf5Dvark3bYSCjWrF7pAd/I77vX84aPM417mmeo
	 P+CmnkhVVsBUQTWdzJljmo5TCM9nXJGL21awCxfwjxlQ7jdomtltO5VanLfJjeJWxI+nX
	 fbe4d9XiqLb4kWTUGJigttPzfux+gTUnkgPu41fARrnLAhGfBeVJvJRHoilBSqGJker7M
	 IAFV8jFSElQU0h4DY/sWpEoLX+zu2DNNgHw8aiKG9pnTSrac5XnFTUsFprUSTJYkxB/nb
	 dpBhCdvyOQhtdGO3/uMUmvi8CpNtSACGs+iMS+mv72ybq742bs1MDxcVRYRjA3cmAlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cEFHaTnC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.27
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011027.outbound.protection.outlook.com [52.103.14.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F590606A320
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F590606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cEFHaTnC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X0wkIAoRlZFngWVq05nsfEj/i+sLy7Ke08eGGz+ZEBv+1agZWG298ystaSu78Z8moMy1zcuFR0eYXLbfdRzlkpyN8O67tkbjo6VdqIlpXPyewyD3OQchKkbJ4nJXK4sJDPsazdpNsr/hqYt0ns3v9qJ5Te2aiDEjqR76e2PRbCl9ZhYxsjfpGabfUTfbX+SumMiqyG8TSdaukm9N1ZzWA/fQiFp4ARDU56TAHKAU/tN+/OuynjpNImx6x66avHb5adHfmhsMZ6tKeL1yRXiIUmVoOX+R+5xLmtLWRDoqp4VRFiVTQBX8dlJcxLp/o0NpQzlEva0houcc6QRnRQWI1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=MtpA0ctc3fH7gWYT2ECFzrHF9szeCW4W3ysvgi1Q+i4=;
 b=UNwf8moBXYzKaD15H6B+xn5s1m12supikDXg2WS1dYvsJzQo8psStDv/NVBEXcErpuZKnB5cVOrUQuLGwu9CaEZgfPIOxU5ReomtGdtVPUUD0SX1NWdkptgIRfVKn7AbYi1dwW5CC/aE1rHsAc6CmfD8qrSMmakKyvS03Iku2pgnjZgySRNPsuGJXqFsnX1lm+qVbCBgE2goe9bcMYOdP12ZKPWN8EaVUeifa7tiBmpVULmPY/1Rda0g30oIAFnbhIu343svUTQtRibXdnZfEcBtK77+1AA6j+kua6s+N8PdM4mSRLSazoZ8SSRhb32mtSU6oaEZkzMXJsatst6MfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MtpA0ctc3fH7gWYT2ECFzrHF9szeCW4W3ysvgi1Q+i4=;
 b=cEFHaTnCgMQ0DvngM389ST7LjHXp3eTLlNNguR2TwSek2kolv/QFa9XMctI0OCRowOvRHLeIUSXkHtRRVsJ9u+iSU1zyUXVzvp03O3XI9rD4SzAZD5VnMg4qorR0C19gacpFHPfRFKt2zBvz2d/YHHYQpCLyZi6aoiWzEAxsv9xfOZio2LVdbvakvt+0SuHgz20DewlVP+zTs6ZpjuseR4qreysgFwBZYXMgSRNZMTpSpmAG3LzOA3N4Du0LAjNuoA0hcHsiN38P3psSPsa7eImkgy4qTnmx4qXUKzw43FKIxWGIJrprpyoDN7qPCcBZMQLCK3xt99M1b7IQ+DGnGQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS7PR05MB7495.namprd05.prod.outlook.com (2603:10b6:5:2d1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 16:14:38 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:14:37 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Dan Carpenter
	<error27@gmail.com>, Yingjie Wang <x-professor@outlook.com>
Subject: [PATCH 0/3] dm zoned: fix metadata recovery and a tertiary superblock
 crash
Thread-Topic: [PATCH 0/3] dm zoned: fix metadata recovery and a tertiary
 superblock crash
Thread-Index: AQHdgOXlsLd/tK6hsUGKY0daMWwyDA==
Date: Mon, 30 Nov 2026 16:14:37 +0000
Message-ID: <20261130161425.3535695-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS7PR05MB7495:EE_
x-ms-office365-filtering-correlation-id: d2630141-589b-4088-d526-08df4efd07d5
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|22091999003|12121999013|15080799012|24021099003|25010399006|19110799012|8062599012|8022599003|38102599003|8060799015|31061999003|3412199025|440099028|102099032|12091999003|3071699003|26121999007|30101999006|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?4S8fzP/GyzWhF+Z3Qsq/60TDtOf3EPrLKXdA6TswhHvxjxNmVHa4slLOEH?=
 =?iso-8859-1?Q?mh4FDNv3l/O5Zz0NVTx+IuUDkPYUE5ffvUPXnbdEIAm1KtxvwHNS5Pi7Wq?=
 =?iso-8859-1?Q?jlyAO5ygA3QtEg7D4K5N3P/wXFq4k86zyF0jFx1fZKOP78yCp3pAa7Filq?=
 =?iso-8859-1?Q?UP/RC8C4nfqcEc0xPtr3RPKYthV07rZ9xtlEFOLImK+Q4E1HzERGcu3RLF?=
 =?iso-8859-1?Q?6EVQgi8drVuiWqAKlQvviLHzo5lG6ia3LF80psj9rLQqWxxosmPP3Jreo5?=
 =?iso-8859-1?Q?GXvbkNVb0XW+hqpwPc480DpiHQmj622PjHTaC+Xzxl7zIN5zXWLv4JKKFh?=
 =?iso-8859-1?Q?jkH+myG89a4EH6PZ/ML0CGqxWxfLjllSnCV1Fr8sUIYK/B9oV9ywrqE2sn?=
 =?iso-8859-1?Q?K/asA7F/83JKWcbqj2/elMawXoEUxqYNa8l5olLUxEz31dxJpfLeWsO7j+?=
 =?iso-8859-1?Q?ja1WesSuy6Vp/wDuCQyODx4pdptUnFuPfGs9t9GEu16t9tXfH/Ad3dqq2e?=
 =?iso-8859-1?Q?xn4mx0k/6hxIzFYT0hTwkJ3XV+UZeE3L7UFAaAdoH3INdDsSW1bhmMOUqy?=
 =?iso-8859-1?Q?gwVtXtg/SgebxzXuPC7k0Hi6lOjRapsQOLq1AJb5awbOP56kfl76DGNA5A?=
 =?iso-8859-1?Q?1TjKKlWWqc3EI4H0CNXH0Lwy3sq3TWNpOtdE18zHIaB15Ev+oBP2wF/4lO?=
 =?iso-8859-1?Q?vhm3FNnW+FLq9kvYUHrH1ad8GQhU+fiSXuElOIQczklhyotiMHs8KfDSpY?=
 =?iso-8859-1?Q?IK4bEm8pVY57JKSq5VjwJhXDzI6NUt9mtPn5pAcno3jKk8OZR+bH2whj/w?=
 =?iso-8859-1?Q?jB2bSlk9mp+Jacv5GmUz4Yx49DyqH8Hb5bc3TN/B+JZsNCI93ia6Rk08g7?=
 =?iso-8859-1?Q?sAhw76zF190qAnh9xqcFaJ4rplgc9YrlFtm1pJUSnJkF88KVbe4Ezx+IZW?=
 =?iso-8859-1?Q?J/+7Qs6USgSZuSYmlce5/c50Zl+bCad2ag9FnX7ZTFaAuF2wp2/NsENUxi?=
 =?iso-8859-1?Q?kAP2gKNRrvUZZ6cvS6vKXEtP58bO8jQfqf370Gn6RkU6LTfvfHFuuZlbKT?=
 =?iso-8859-1?Q?JX8RvNd+UQQNXs7jJqsoYD6S7mHPB09vy243CS0Qfq1EKJqoSoSA2qMvGa?=
 =?iso-8859-1?Q?cu9w15E9L4JcEPBCLIUPRMaITpmAD+/XmTc77czqh0xQpB5NnatQieJA0i?=
 =?iso-8859-1?Q?4uhzD15QFRDWM1LFSzw7mpR8uahsqGMoszQZv8DukarJWtn0EJ1z09uy?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Aj85nZMvwb1e0aUBYd8duBkf8QGrCjWUS8LoduKl5DylBBL0u/YifORpZv?=
 =?iso-8859-1?Q?ToK0pfa3S1LBBaNuMcnJBh8Yk+mxDSYbCqbdA3O5enuQJ4sueYFIZPAfO/?=
 =?iso-8859-1?Q?J0reDxktHTsYQ5QypMGuLKPUvYO+JcADsO2ZSLvi9HJaHOiiXeZjudsUx1?=
 =?iso-8859-1?Q?XCWW7/BiCgfakLkaV4HXp+pCMMq6jePdqf8zLTF+epoxZcI+Tb8f/DR04Z?=
 =?iso-8859-1?Q?KsTK0MQ6GXFpS10cGzfNaAU4Kj9gi7DLem3Y04PxuGD/I2GWlvWgXEUYAZ?=
 =?iso-8859-1?Q?LxOtyvH2nF3kTWBB9sqC/y/cDBs/sf48zW69xCVqgmqobvI6mYTdnI9UTQ?=
 =?iso-8859-1?Q?XGUK6rwWMSM9jInVWFMFLaqB9Hvzjw0zNeowDqYrpLHI8LFiAEYnoD6Ogi?=
 =?iso-8859-1?Q?sv1uJz2wsydhE3CTuJgY4gvjL8f38XY5BqWwgodT1HmXS9ZVpn5uQM9Z74?=
 =?iso-8859-1?Q?lgB5BG6H57fYGFDiKGVdpCXFWvzpjj9UWRulOVD/RC7NP0elfwnIe+fxqy?=
 =?iso-8859-1?Q?puJ9FDtJxRsCCsClP3MgybbF8fwzYrfufJztl75vWeDqow+7EAhYjA/9qw?=
 =?iso-8859-1?Q?aHYIa33aIjzHqcIGhYwfllwNg5SLFUQmQf1t6wtvBaOrNZZSQ7a09QiUNC?=
 =?iso-8859-1?Q?tYjQrTlieVdKWVGXN91FCAcQGm3SQ8oXMf+DjjIEmXpKicYLQj/SjXO6ot?=
 =?iso-8859-1?Q?Z8uce+4Fg6pdxeDrAujXmcDkVdolsr/4dzAvkicASbovZUtgy836bVhDBs?=
 =?iso-8859-1?Q?3fQBcO6vfb88b3tN2m08qWj3j6d2mOrcderWilQaQwAXeWFLDiLyj+XgbM?=
 =?iso-8859-1?Q?kkpGnoPqf28E4t5vg3mldBPd4Zst+2QuG4Fq57piWITheVAPocxVRIHayw?=
 =?iso-8859-1?Q?KmDpF7VoSDkRb0mef2idqpgTJGaTITeex1huzGfU1zO5XM6UI2dQLuYVQI?=
 =?iso-8859-1?Q?IP/+ykSrc4v93lPktHYIKjEh3ji4DqfYrTlzlFMIm07jr4vyaufBzGI3aU?=
 =?iso-8859-1?Q?HxI+08n9sDapk4r2wF1pDRuKlmPddihACK1pzTFmQV8GIFOdx1j0tM70Ms?=
 =?iso-8859-1?Q?LpTN/iPknQMw5ivDImj6l43+Gy5CaTccKAw643cXoS1GR+EhFWypbE39af?=
 =?iso-8859-1?Q?HHSnqrQzrsx0JW38FMmC4eREAvdGVhH0H10nnCOj4SspGKXhMRbkGlygt/?=
 =?iso-8859-1?Q?y99ZWtw7KvBy2RTP9qVtuRI9tQlKqGsDt/QiH8jpwLCU44Z2FVzpri+ASu?=
 =?iso-8859-1?Q?6XpggUioVMOWhsKzQ6F5jyZbzKc2CMWt2FwUwtIuWPioaHDTxM6HKrI7Fh?=
 =?iso-8859-1?Q?oMtOVAlOMuOmk/oPq0AUpZVOD1QQ+AZWL5R/lDwhzxZsNfmacCFA5RER4k?=
 =?iso-8859-1?Q?KTbFpWr3/SMEmWJDfs5fJbuYu7mQG0B11+yQLpX2YI9CkNT5cRWhYYm5xx?=
 =?iso-8859-1?Q?Qmg32P5TXdZ+D2Nu?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: d2630141-589b-4088-d526-08df4efd07d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:14:37.4733
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR05MB7495

Patch 1 fixes an invalid free when the tertiary superblock of a zoned=0A=
device cannot be read.  Dan Carpenter reported it as a double free after=0A=
an allocation failure.  A read error also triggers it and results in a=0A=
NULL pointer dereference.=0A=
=0A=
Patches 2 and 3 fix the recovery from the secondary superblock.  With=0A=
some volumes formatted with dmzadm, for example on a 14 TB drive with=0A=
256 MiB zones, loading the table fails with -EIO if the primary=0A=
superblock is corrupted, although the secondary one is valid.  Patch 3=0A=
fixes the search for it.  Patch 2 is needed first, because the recovery=0A=
writes to the metadata zones before they are checked.=0A=
=0A=
Tested with KASAN on null_blk devices, including fault injection and the=0A=
recovery of volumes formatted with dmzadm.  All of these problems were=0A=
reproduced without the series and are gone with it.=0A=
=0A=
Yingjie Wang (3):=0A=
  dm zoned: fix invalid free when reading a tertiary superblock fails=0A=
  dm zoned: check the metadata zones before recovering a metadata set=0A=
  dm zoned: fix the search for the secondary superblock=0A=
=0A=
 drivers/md/dm-zoned-metadata.c | 49 +++++++++++++++++++---------------=0A=
 1 file changed, 28 insertions(+), 21 deletions(-)=0A=
=0A=
=0A=
base-commit: 5feb56b402e9827d599b4076da9ad71c374b9ef5=0A=
